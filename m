From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 11:05:03 +0000
Message-ID: <40816.c390623829@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390623829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=07650445-fd18-4320-af50-6a0c19ed745e)

The following builds were skipped because they don't evaluate on aarch64-linux: btchip

Partial log (click to expand)
```
Cannot nix-instantiate `btchip' because:
[31;1merror:[0m attribute 'btchip' in selection path 'btchip' not found

```
