From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 22:33:03 +0000
Message-ID: <45823.c417488803@nixpkgs.nixlore.dev>
In-Reply-To: <45823@nixpkgs.nixlore.dev>
References: <45823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45823#issuecomment-417488803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45823&attempt_id=b4a639ec-6443-4f8c-aaf9-a085c439f822)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.lightdm

Partial log (click to expand)
```
Cannot nix-instantiate `tests.lightdm' because:
error: attribute 'lightdm' in selection path 'tests.lightdm' not found

```
