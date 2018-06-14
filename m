From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoken: 0.90 -> 0.92
Date: Thu, 14 Jun 2018 04:36:40 +0000
Message-ID: <41960.c397167774@nixpkgs.nixlore.dev>
In-Reply-To: <41960@nixpkgs.nixlore.dev>
References: <41960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41960#issuecomment-397167774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41960&attempt_id=cacf608b-e88d-4f21-abdf-90fe4aedeb3a)

Attempted: stoken

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92
shrinking /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/bin/stoken-gui
shrinking /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/bin/stoken
shrinking /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/lib/libstoken.so.1.3.0
gzipping man pages under /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/lib  /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92/bin
patching script interpreter paths in /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92
checking for references to /build in /nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92...
/nix/store/hygpmiw7a636bsydqyrkh1rqiw5f36nh-stoken-0.92
```
