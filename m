From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: override files should be in /etc/firejail
Date: Wed, 03 Oct 2018 08:40:49 +0000
Message-ID: <47718.c426556880@nixpkgs.nixlore.dev>
In-Reply-To: <47718@nixpkgs.nixlore.dev>
References: <47718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47718#issuecomment-426556880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47718&attempt_id=0c240598-9578-4437-98a7-874ade515fdb)

Attempted: firejail

Partial log (click to expand)
```
shrinking /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/lib/firejail/libtrace.so
shrinking /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/bin/firecfg
shrinking /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/bin/firemon
shrinking /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/bin/firejail
gzipping man pages under /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/lib  /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56/bin
patching script interpreter paths in /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56
checking for references to /build in /nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56...
/nix/store/82kpzpzm0zfbpgql262hfg23c0l0llm7-firejail-0.9.56
```
