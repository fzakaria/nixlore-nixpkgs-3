From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_11: Allow only one of GOARM={5,6,7}
Date: Tue, 04 Sep 2018 09:44:25 +0000
Message-ID: <46031.c418306787@nixpkgs.nixlore.dev>
In-Reply-To: <46031@nixpkgs.nixlore.dev>
References: <46031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46031#issuecomment-418306787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46031&attempt_id=43768241-8789-41de-9fa3-100c089711fc)

The following builds were skipped because they don't evaluate on aarch64-linux: go_1_11

Partial log (click to expand)
```
Cannot nix-instantiate `go_1_11' because:
error: while evaluating the attribute 'GOARM' of the derivation 'go-1.11' at /var/lib/gc-of-borg/nix-test-rs-19/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-19/pkgs/stdenv/generic/make-derivation.nix:179:11:
while evaluating the attribute 'lib.intersectList' at /var/lib/gc-of-borg/nix-test-rs-19/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-19/pkgs/stdenv/generic/default.nix:139:14:
attribute 'intersectList' missing, at /var/lib/gc-of-borg/nix-test-rs-19/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-19/pkgs/development/compilers/go/1.11.nix:142:21

```
