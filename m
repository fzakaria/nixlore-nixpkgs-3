From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.79 -> 110.84
Date: Sat, 17 Nov 2018 10:04:02 +0000
Message-ID: <50489.c439605217@nixpkgs.nixlore.dev>
In-Reply-To: <50489@nixpkgs.nixlore.dev>
References: <50489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50489#issuecomment-439605217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50489&attempt_id=b2d1b138-a3a4-4e4d-9f8c-3f277bcbf705)

The following builds were skipped because they don't evaluate on aarch64-linux: smlnj

Partial log (click to expand)
```
Cannot nix-instantiate `smlnj' because:
error: i686 Linux package set can only be used with the x86 family.

```
