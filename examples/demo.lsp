;;; 演示：生成分格、标注、料牌、材料表和 2D 轴测图
;;; 在空白图形中执行：(load " .../examples/demo.lsp") 然后输入 CWDemo

(defun c:CWDemo (/ ss)
  ;; 请先加载 curtainwall_kit.lsp
  (cw:init-env)
  ;; 立面分格
  (setq *cw-cols* 3 *cw-rows* 2)
  (cw:draw-grid '(0 0) '(6000 4000) 3 2 20 T)
  (cw:dim-grid '(0 0) '(6000 4000))
  ;; 料牌与材料表
  (cw:insert-tag '(0 -1500)
    (list (cons "项目名称" "演示项目")
          (cons "施工位置" "东立面一层")
          (cons "加工板材" "3.0mm氟碳喷涂铝板")
          (cons "加工说明" "折边20mm")))
  (cw:write-bom '(0 -3000))
  ;; 截面 -> 2D 轴测图
  (command "_.PLINE" '(8000 0) '(8600 0) '(8600 200) '(8200 200) '(8200 100) '(8000 100) "_C")
  (setq ss (ssadd (entlast)))
  (cw:iso-from-section ss 1200 '(11000 0))
  (princ "\n演示完成。输入 A 可旋转轴测图放置方向。\n")
  (princ)
)
