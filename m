From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoin: fix build
Date: Fri, 10 Aug 2018 13:20:52 +0000
Message-ID: <44871.c412080128@nixpkgs.nixlore.dev>
In-Reply-To: <44871@nixpkgs.nixlore.dev>
References: <44871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44871#issuecomment-412080128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44871&attempt_id=4ec3e2f7-a0ad-4e19-9be2-95f521130885)

Attempted: altcoins.namecoin, altcoins.namecoind

Partial log (click to expand)
```
shrinking /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/bin/namecoin-qt
shrinking /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/bin/namecoin-tx
shrinking /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/lib/libnamecoinconsensus.so.0.0.0
gzipping man pages under /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/lib  /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2/bin
patching script interpreter paths in /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2
checking for references to /build in /nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2...
/nix/store/apyhjbvqg0qr1mcqgkmcp9dbzgvmpy4v-namecoin-nc0.15.99-name-tab-beta2
/nix/store/609snhj6jd85r8g7nn7am2z68z5nncpg-namecoind-nc0.15.99-name-tab-beta2
```
