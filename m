From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 11:05:25 +0000
Message-ID: <40816.c390623898@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390623898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=6b86d77a-7db7-43e1-ad18-348047296c43)

The following builds were skipped because they don't evaluate on x86_64-linux: btchip

Partial log (click to expand)
```
Cannot nix-instantiate `btchip' because:
error: attribute 'btchip' in selection path 'btchip' not found

```
