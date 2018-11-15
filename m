From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasm: init at 1.73.04
Date: Thu, 15 Nov 2018 01:23:23 +0000
Message-ID: <50378.c438880933@nixpkgs.nixlore.dev>
In-Reply-To: <50378@nixpkgs.nixlore.dev>
References: <50378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50378#issuecomment-438880933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50378&attempt_id=3d26e207-1c43-48d1-832a-53ca528003cf)

The following builds were skipped because they don't evaluate on aarch64-linux: fasm

Partial log (click to expand)
```
Cannot nix-instantiate `fasm' because:
error: i686 Linux package set can only be used with the x86 family.

```
