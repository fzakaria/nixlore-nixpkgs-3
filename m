From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: init at 1.0.1
Date: Thu, 15 Nov 2018 23:17:37 +0000
Message-ID: <50435.c439225393@nixpkgs.nixlore.dev>
In-Reply-To: <50435@nixpkgs.nixlore.dev>
References: <50435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50435#issuecomment-439225393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50435&attempt_id=5fa97742-ca49-4afc-be9b-adf5b85b5f31)

Attempted: procdump

Partial log (click to expand)
```
cp procdump.1 /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1
shrinking /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1/bin/procdump
gzipping man pages under /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1/bin
patching script interpreter paths in /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1
checking for references to /build in /nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1...
/nix/store/gnkvd65ss5zkrs9zahfdv9gdqhcbykzi-procdump-1.0.1
```
