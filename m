From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:34:42 +0000
Message-ID: <51137.c442187982@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442187982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=d03e0fa3-46ae-425a-a800-0775298142fc)

The following builds were skipped because they don't evaluate on aarch64-linux: nixosTests.postgresql

Partial log (click to expand)
```
Cannot nix-instantiate `nixosTests.postgresql' because:
error: attribute 'nixosTests' in selection path 'nixosTests.postgresql' not found

```
