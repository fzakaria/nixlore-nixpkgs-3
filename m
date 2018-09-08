From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.9.0 -> 0.10.0
Date: Sat, 08 Sep 2018 12:19:31 +0000
Message-ID: <46331.c419638086@nixpkgs.nixlore.dev>
In-Reply-To: <46331@nixpkgs.nixlore.dev>
References: <46331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46331#issuecomment-419638086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46331&attempt_id=12c38792-cc90-480e-8e0e-9df3f4e52dc2)

Attempted: ripgrep

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0/man to /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0
shrinking /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0/bin/rg
gzipping man pages under /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0/bin
patching script interpreter paths in /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0
checking for references to /build in /nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0...
/nix/store/6zppmvi9vi5nps8p0wz06y82mw0rqwy9-ripgrep-0.10.0
```
