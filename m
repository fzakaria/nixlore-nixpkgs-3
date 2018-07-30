From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reportlab: remove test files that require network for the tests to pass
Date: Mon, 30 Jul 2018 22:04:07 +0000
Message-ID: <44244.c409027052@nixpkgs.nixlore.dev>
In-Reply-To: <44244@nixpkgs.nixlore.dev>
References: <44244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44244#issuecomment-409027052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44244&attempt_id=33287c71-ca80-43fe-99df-523968fba077)

The following builds were skipped because they don't evaluate on aarch64-linux: reportlab

Partial log (click to expand)
```
Cannot nix-instantiate `reportlab' because:
error: attribute 'reportlab' in selection path 'reportlab' not found

```
