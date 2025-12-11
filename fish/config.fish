if status is-interactive
    # Commands to run in interactive sessions can go here
    # Example: Simplify the prompt for a clean look
    set -g theme_display_user yes
    set -g theme_display_host yes
    set -g theme_display_git yes
end

# Include system paths for tools like brew, git, etc.
set -gx PATH /opt/homebrew/bin /usr/local/bin $PATH
starship init fish | source
