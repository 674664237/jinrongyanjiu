# =============================
# 🧪 Git 团队协作模拟练习脚本
# =============================

# 进入家目录，创建练习文件夹
cd ~
rm -rf git-collab-practice          # 如果之前存在，先删除
mkdir git-collab-practice
cd git-collab-practice

# 初始化仓库
git init

# 设置用户信息（避免警告）
git config user.name "jinniuqiao"
git config user.email "674664237@qq.com"

# -----------------------------
# 第一步：初始化主干 (main)
# -----------------------------
# 重命名默认分支为 main（兼容新旧 Git）
git branch -m master main 2>/dev/null || true

# 创建初始 todo.md
cat > todo.md <<EOF
# 待办事项

- [ ] 完成 Git 练习
EOF

git add todo.md
git commit -m "feat: init todo list"

# -----------------------------
# 第二步：开发者 A —— 添加“学习 Git”
# -----------------------------
git switch -c feature-a

echo "- [ ] 学习 Git" >> todo.md
git add todo.md
git commit -m "feat(A): add '学习 Git' task"

# -----------------------------
# 第三步：开发者 B —— 添加“写代码”（基于原始 main）
# -----------------------------
git switch main
git switch -c feature-b

echo "- [ ] 写代码" >> todo.md
git add todo.md
git commit -m "feat(B): add '写代码' task"

# -----------------------------
# 第四步：合并 A 的工作到 main
# -----------------------------
git switch main
git merge feature-a -m "Merge branch 'feature-a'"

# -----------------------------
# 第五步：尝试合并 B 的工作 → 触发冲突！
# -----------------------------
echo "👉 尝试合并 feature-b（将产生冲突）..."
git merge feature-b

# -----------------------------
# 第六步：自动解决冲突（脚本方式）
# -----------------------------
# 手动构建无冲突的 todo.md
cat > todo.md <<EOF
# 待办事项

- [ ] 完成 Git 练习
- [ ] 学习 Git
- [ ] 写代码
EOF

# 标记冲突已解决并提交
git add todo.md
git commit -m "Merge feature-b: resolve conflict"

# -----------------------------
# 第七步：查看结果
# -----------------------------
echo ""
echo "✅ 协作流程完成！最终内容："
cat todo.md

echo ""
echo "📜 提交历史："
git log --graph --oneline --all

echo ""
echo "🎉 恭喜！你成功模拟了团队协作 + 冲突解决！"