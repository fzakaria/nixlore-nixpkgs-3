From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proposition: Have an XDG configuration setting
Date: Sat, 30 Sep 2017 06:51:26 +0000
Message-ID: <29945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29945
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I like to sync my dotfiles across machines in a repository. It's easier to do with programs that comply with XDG specs as there is a clean separation between cache files and config ($XDG_CACHE_HOME)/$XDG_CONFIG_HOME. Some programs don't follow XDG but their behavior can still be changed (via environment variables) to mimic XDG. For instance for zsh one can set ZDOTDIR="$XDG_CONFIG_HOME/zsh".
A list of such software is available
https://wiki.archlinux.org/index.php/XDG_Base_Directory_support

I wonder if this could be generalized via some nixos option, i.e., autoexport some variables (or wrap programs to use command line flags towards the config path) so that program behaves more XDG-like. 

Might be problematic and more of a toy-thing but I would fancy sthg like that xD (and can contribute to it)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29945
