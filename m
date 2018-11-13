From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: add extraFlags option
Date: Tue, 13 Nov 2018 23:55:57 +0000
Message-ID: <49885.c438484265@nixpkgs.nixlore.dev>
In-Reply-To: <49885@nixpkgs.nixlore.dev>
References: <49885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49885#issuecomment-438484265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49885&attempt_id=115c9797-6f0f-4c99-80bd-569fe0876ce6)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.nixosTests.networking.scripted.dhcpSimple

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nixosTests.networking.scripted.dhcpSimple' because:
error: attribute 'nixosTests' in selection path 'tests.nixosTests.networking.scripted.dhcpSimple' not found

```
