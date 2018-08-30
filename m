From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.26.0 -> 1.28.0
Date: Thu, 30 Aug 2018 21:49:54 +0000
Message-ID: <45817.c417478369@nixpkgs.nixlore.dev>
In-Reply-To: <45817@nixpkgs.nixlore.dev>
References: <45817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45817#issuecomment-417478369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45817&attempt_id=8bf49dbb-6475-45e1-b41e-6e5e2a7ba9fb)

The following builds were skipped because they don't evaluate on x86_64-linux: lightdm

Partial log (click to expand)
```
Cannot nix-instantiate `lightdm' because:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory

```
