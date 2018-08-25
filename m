From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Sat, 25 Aug 2018 07:45:00 +0000
Message-ID: <45564.c415950048@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415950048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=171f5287-94c4-437f-86c9-3ac82f415613)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.tensorflow

Partial log (click to expand)
```
Cannot nix-instantiate `haskellPackages.tensorflow' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'tensorflow-0.2.0.0' at /var/lib/gc-of-borg/nix-test-rs-8/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-8/pkgs/stdenv/generic/make-derivation.nix:179:11:
while evaluating the attribute 'src' of the derivation 'libtensorflow-1.10.0' at /var/lib/gc-of-borg/nix-test-rs-8/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-8/pkgs/stdenv/generic/make-derivation.nix:179:11:
while evaluating the derivation attribute 'name' at /var/lib/gc-of-borg/nix-test-rs-8/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-8/pkgs/stdenv/generic/make-derivation.nix:179:11:
libtensorflow is not available for this platform!

```
