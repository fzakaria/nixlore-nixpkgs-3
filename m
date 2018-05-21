From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 11:05:12 +0000
Message-ID: <40816.c390623859@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390623859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=8d093a03-bdf6-4756-bf5c-e634b9bbf6b7)

The following builds were skipped because they don't evaluate on x86_64-darwin: btchip

Partial log (click to expand)
```
Cannot nix-instantiate `btchip' because:
[31;1merror:[0m attribute 'btchip' in selection path 'btchip' not found

```
