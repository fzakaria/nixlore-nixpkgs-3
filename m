From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite-agent: 2.1.13 -> 2.6.9
Date: Fri, 16 Feb 2018 17:37:44 +0000
Message-ID: <35034.c366305183@nixpkgs.nixlore.dev>
In-Reply-To: <35034@nixpkgs.nixlore.dev>
References: <35034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35034#issuecomment-366305183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35034&attempt_id=332f44ad-b310-4c20-b74d-c6523ad48b2b)

Partial log (click to expand)
```
error: while evaluating the attribute 'buildInputs' of the derivation 'buildkite-agent-2.6.9' at /var/lib/gc-of-borg/nix-test-rs-3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-3/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute 'GOARCH' of the derivation 'go-1.9.2' at /var/lib/gc-of-borg/nix-test-rs-3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-3/pkgs/stdenv/generic/make-derivation.nix:98:11:
Unsupported system
```
