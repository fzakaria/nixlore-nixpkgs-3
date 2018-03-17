From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 17 Mar 2018 01:59:37 +0000
Message-ID: <37205.c373886213@nixpkgs.nixlore.dev>
In-Reply-To: <37205@nixpkgs.nixlore.dev>
References: <37205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37205#issuecomment-373886213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37205&attempt_id=f62797fa-3011-4533-80cd-7aa30354767e)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/bin/keepassxc-proxy
shrinking /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/bin/keepassxc
gzipping man pages under /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/lib  /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1/bin
patching script interpreter paths in /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1
checking for references to /build in /nix/store/kw0nxgzy6r86s10g7bs5kdvy6gmw8g30-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```
