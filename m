From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:53:22 +0000
Message-ID: <41031.c392519398@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392519398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=2ac6fd7c-99ec-4fc6-bb15-b0e58c7eeb2d)

The following builds were skipped because they don't evaluate on x86_64-linux: wiregard-tools

Partial log (click to expand)
```
Cannot nix-instantiate `wiregard-tools' because:
error: attribute 'wiregard-tools' in selection path 'wiregard-tools' not found

```
