From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 16:53:53 +0000
Message-ID: <38008.c376957905@nixpkgs.nixlore.dev>
In-Reply-To: <38008@nixpkgs.nixlore.dev>
References: <38008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38008#issuecomment-376957905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38008&attempt_id=f79a874a-9b6d-48b8-a24e-93261aa0662a)

Attempted: mate.caja

Partial log (click to expand)
```
shrinking /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/bin/.caja-connect-server-wrapped
shrinking /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/bin/.caja-autorun-software-wrapped
shrinking /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/bin/.caja-file-management-properties-wrapped
shrinking /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/lib/libcaja-extension.so.1.4.0
gzipping man pages under /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/lib  /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1/bin
patching script interpreter paths in /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1
checking for references to /build in /nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1...
/nix/store/ldcsqk6apjpigv38q8h6ns6ibyi8ch3j-caja-1.20.1
```
