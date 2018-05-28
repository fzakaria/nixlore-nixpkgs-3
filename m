From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 13:27:56 +0000
Message-ID: <41031.c392526989@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392526989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=d76d40fe-038a-4dcf-8aad-18cfa8d8ec7b)

The following builds were skipped because they don't evaluate on x86_64-darwin: wiregard-tools

Partial log (click to expand)
```
Cannot nix-instantiate `wiregard-tools' because:
error: attribute 'wiregard-tools' in selection path 'wiregard-tools' not found

```
