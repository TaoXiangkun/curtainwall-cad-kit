"""把 UTF-8 源码转换成 AutoCAD 可正确加载的 GBK(ANSI) LISP 文件。

用法：python build.py
输出：curtainwall_kit.lsp（GBK 编码，直接在 AutoCAD 中 APPLOAD 加载）
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PAIRS = [
    ("curtainwall_kit.utf8.lsp", "curtainwall_kit.lsp"),
    ("examples/demo.utf8.lsp", "examples/demo.lsp"),
]

for src_name, dst_name in PAIRS:
    src = ROOT / src_name
    dst = ROOT / dst_name
    if not src.exists():
        continue
    text = src.read_text(encoding="utf-8")
    try:
        data = text.encode("gbk")
    except UnicodeEncodeError as exc:
        bad = sorted({text[exc.start:exc.end]})
        raise SystemExit(f"{src_name} 含无法用 GBK 编码的字符：" + " ".join(bad))
    dst.write_bytes(data)
    print(f"已生成 {dst_name}（GBK，{len(data)} 字节）")
