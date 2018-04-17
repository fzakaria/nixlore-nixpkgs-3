From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 331 -> 332
Date: Tue, 17 Apr 2018 02:36:03 +0000
Message-ID: <39028.c381812713@nixpkgs.nixlore.dev>
In-Reply-To: <39028@nixpkgs.nixlore.dev>
References: <39028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39028#issuecomment-381812713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39028&attempt_id=23c9f3a3-8984-4770-aa7f-7813f4f98990)

Attempted: xterm

Partial log (click to expand)
```
shrinking /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/bin/.resize-wrapped
shrinking /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/bin/.xterm-wrapped
gzipping man pages under /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/lib  /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/bin
patching script interpreter paths in /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332
/nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/bin/.koi8rxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332/bin/.uxterm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332...
/nix/store/z5digwa447rm08z7y1krc13km16lqwnl-xterm-332
```
