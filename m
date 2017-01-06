From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf: missing manpage
Date: Fri, 06 Jan 2017 09:15:32 +0000
Message-ID: <21706.c270862552@nixpkgs.nixlore.dev>
In-Reply-To: <21706@nixpkgs.nixlore.dev>
References: <21706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21706#issuecomment-270862552
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't even get it to install with a nixpkgs clone :(

no idea what's wrong
```
installing ‘go1.7-fzf-0.15.9’
these derivations will be built:
  /nix/store/x0d1yxw2h7zcfi4hjhwzafzw9n06k7l8-go1.7-fzf-0.15.9.drv
building path(s) ‘/nix/store/c4qkdnbkjqgkswcvl3p6mlc62qy1icdg-go1.7-fzf-0.15.9’, ‘/nix/store/ijac3vkld9kn166y2dkwhi0mdv2dn7xq-go1.7-fzf-0.15.9-bind’
unpacking sources
unpacking source archive /nix/store/4hq1nwgiqa5ka5izybsj320fj24xz59g-fzf-0.15.9-src
source root is fzf-0.15.9-src
patching sources
configuring
grep: Invalid range end
unpacking source archive /nix/store/nw94wyz4qcw5d1mvhk61r66r75spbrzz-go-isatty-66b8e73
unpacking source archive /nix/store/4sxxnbzd6vj9zn919kwxl7svqpal522r-go-runewidth-63c378b
unpacking source archive /nix/store/mkz4pcccg9syazjqjhqjyd7bx0waymi2-go-shellwords-35d512a
building
github.com/junegunn/go-isatty
github.com/junegunn/fzf/src/util
github.com/junegunn/go-isatty
github.com/junegunn/fzf/src/util
github.com/junegunn/fzf/src/algo
github.com/junegunn/fzf/src/tui
# github.com/junegunn/fzf/src/tui
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
github.com/junegunn/go-isatty
github.com/junegunn/go-runewidth
github.com/junegunn/fzf/src/tui
github.com/junegunn/go-shellwords
github.com/junegunn/fzf/src/util
github.com/junegunn/fzf/src/algo
# github.com/junegunn/fzf/src/tui
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
github.com/junegunn/fzf/src
github.com/junegunn/go-isatty
github.com/junegunn/fzf/src/tui
github.com/junegunn/go-runewidth
github.com/junegunn/go-shellwords
github.com/junegunn/fzf/src/util
github.com/junegunn/fzf/src/algo
# github.com/junegunn/fzf/src/tui
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
github.com/junegunn/fzf/src
github.com/junegunn/fzf/src/fzf
installing
/private/var/folders/f9/659cvst9763_lpjmfmqvvtnw0000gn/T/nix-build-go1.7-fzf-0.15.9.drv-0/go /private/var/folders/f9/659cvst9763_lpjmfmqvvtnw0000gn/T/nix-build-go1.7-fzf-0.15.9.drv-0
/private/var/folders/f9/659cvst9763_lpjmfmqvvtnw0000gn/T/nix-build-go1.7-fzf-0.15.9.drv-0
mkdir: missing operand
Try 'mkdir --help' for more information.
builder for ‘/nix/store/x0d1yxw2h7zcfi4hjhwzafzw9n06k7l8-go1.7-fzf-0.15.9.drv’ failed with exit code 1
error: build of ‘/nix/store/x0d1yxw2h7zcfi4hjhwzafzw9n06k7l8-go1.7-fzf-0.15.9.drv’ failed
```
