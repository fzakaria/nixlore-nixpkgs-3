From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1655 -> 8.1.0001
Date: Sat, 19 May 2018 04:46:54 +0000
Message-ID: <40750.c390378731@nixpkgs.nixlore.dev>
In-Reply-To: <40750@nixpkgs.nixlore.dev>
References: <40750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40750#issuecomment-390378731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40750&attempt_id=30d2940e-fbed-4b64-884a-783ac7fd342d)

Attempted: vim

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/bin
patching script interpreter paths in /nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/bin/vimtutor: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/share/vim/vim81/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
basename: invalid option -- 'w'
Try 'basename --help' for more information.
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/share/vim/vim81/tools/ref: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/share/vim/vim81/tools/vimm: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001/share/vim/vim81/tools/vimspell.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/971a128qyr2cprvwzpczs78vml4mzaqr-vim-8.1.0001
```
