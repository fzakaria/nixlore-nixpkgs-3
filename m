From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix variable spelling in NixOS module
Date: Fri, 30 Nov 2018 12:37:36 +0000
Message-ID: <51273.c443191410@nixpkgs.nixlore.dev>
In-Reply-To: <51273@nixpkgs.nixlore.dev>
References: <51273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51273#issuecomment-443191410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51273&attempt_id=ee1e83a9-e65d-4ba5-a180-adf63e68c051)

The following builds were skipped because they don't evaluate on x86_64-darwin: nixosTests.postgresql

Partial log (click to expand)
```
Cannot nix-instantiate `nixosTests.postgresql' because:
error: attribute 'nixosTests' in selection path 'nixosTests.postgresql' not found

```
