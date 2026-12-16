if status is-interactive
	# Commands to run in interactive sessions can go here
	# 关闭欢迎语
	set fish_greeting ""
	# 终端美化
	starship init fish | source
end

# set -gx http_proxy "http://127.0.0.1:7890"
# set -gx https_proxy "http://127.0.0.1:7890"

# 激活 pipx 和 uv 环境
fish_add_path "$HOME/.local/bin"

# 激活 jekyll 和 bundle 环境 
fish_add_path "$HOME/.local/share/gem/ruby/3.4.0/bin"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
# if test -f /opt/miniforge3/bin/conda
#     eval /opt/miniforge3/bin/conda "shell.fish" "hook" $argv | source
# else
#     if test -f "/opt/miniforge3/etc/fish/conf.d/conda.fish"
#         . "/opt/miniforge3/etc/fish/conf.d/conda.fish"
#     else
#         set -x PATH "/opt/miniforge3/bin" $PATH
#     end
# end
# <<< conda initialize <<<

# ----------------------------------------------------
# AMD/Xilinx Vivado 2020.2 环境变量配置 (Fish 语法)
# ----------------------------------------------------
if test -d /home/flyingyu/Xilinx/Vivado/2020.2
    # 将 Vivado 的可执行文件路径加入 Fish 的 PATH
    fish_add_path /home/flyingyu/Xilinx/Vivado/2020.2/bin
    fish_add_path /home/flyingyu/Xilinx/DocNav
    
    # 彻底解决 Vivado 在现代 Linux/Fish 下的白屏、灰屏、透明死锁问题
    set -gx _JAVA_AWT_WM_NONREPARENTING 1
end
