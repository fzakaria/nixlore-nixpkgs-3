From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links: 2.14 -> 2.15
Date: Mon, 26 Mar 2018 02:38:26 +0000
Message-ID: <37829.c376030336@nixpkgs.nixlore.dev>
In-Reply-To: <37829@nixpkgs.nixlore.dev>
References: <37829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37829#issuecomment-376030336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37829&attempt_id=debeab81-b0a9-41a7-ad24-0da472f910b6)

Attempted: links

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15/man to /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15
shrinking /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15/bin/links
gzipping man pages under /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15/bin
patching script interpreter paths in /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15
checking for references to /build in /nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15...
/nix/store/sv2bhipkaba7wbgkwinbq1xs430zmvra-links2-2.15
```
