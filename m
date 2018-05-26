From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.997 -> 0.8.1014
Date: Sat, 26 May 2018 13:58:38 +0000
Message-ID: <40966.c392263358@nixpkgs.nixlore.dev>
In-Reply-To: <40966@nixpkgs.nixlore.dev>
References: <40966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40966#issuecomment-392263358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40966&attempt_id=52486dd0-106f-4343-bed7-85c3738d8bc2)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zy6805ydnj717cgacq9kskc3i32cxh6m-jackett-0.8.1014/bin
patching script interpreter paths in /nix/store/zy6805ydnj717cgacq9kskc3i32cxh6m-jackett-0.8.1014
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/zy6805ydnj717cgacq9kskc3i32cxh6m-jackett-0.8.1014/share/jackett-0.8.1014/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/zy6805ydnj717cgacq9kskc3i32cxh6m-jackett-0.8.1014
```
