From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1_0: 1.1.0h -> 1.1.0i
Date: Wed, 15 Aug 2018 20:50:37 +0000
Message-ID: <45080.c413331892@nixpkgs.nixlore.dev>
In-Reply-To: <45080@nixpkgs.nixlore.dev>
References: <45080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45080#issuecomment-413331892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45080&attempt_id=6b02f3d4-eaf6-4cdb-a280-a7f4e4eb184f)

Attempted: openssl_1_1_0

Partial log (click to expand)
```
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zd75i4byr901wyranvshgmfhvzqn3hp-openssl-1.1.0i-dev/lib
patching script interpreter paths in /nix/store/6zd75i4byr901wyranvshgmfhvzqn3hp-openssl-1.1.0i-dev
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6lfclngxsgbxn8lqmf648y3xxakc1k4-openssl-1.1.0i/lib
patching script interpreter paths in /nix/store/a6lfclngxsgbxn8lqmf648y3xxakc1k4-openssl-1.1.0i
gzipping man pages under /nix/store/4gqdq65dffm16jjilz7zr0nyl0qx96nf-openssl-1.1.0i-man/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4gqdq65dffm16jjilz7zr0nyl0qx96nf-openssl-1.1.0i-man
/nix/store/isr6ksa2m5ww9ji86ywf96n416cmc1cq-openssl-1.1.0i-bin
```
