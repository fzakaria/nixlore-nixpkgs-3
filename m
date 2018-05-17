From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xqilla: 2.3.3 -> 2.3.4
Date: Thu, 17 May 2018 07:00:26 +0000
Message-ID: <40628.c389765375@nixpkgs.nixlore.dev>
In-Reply-To: <40628@nixpkgs.nixlore.dev>
References: <40628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40628#issuecomment-389765375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40628&attempt_id=4b2b41a3-310d-48ed-9a42-6a0058351961)

Attempted: xqilla

Partial log (click to expand)
```
make[1]: Leaving directory '/build/XQilla-2.3.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4
shrinking /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4/bin/xqilla
shrinking /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4/lib/libxqilla.so.2.4.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4/lib  /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4/bin
patching script interpreter paths in /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4
checking for references to /build in /nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4...
/nix/store/mqqax9a1sb2n2w24nh4ngfd3rrh13nvb-xqilla-2.3.4
```
