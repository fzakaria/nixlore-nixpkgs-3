From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyunbound: 1.6.0 -> 1.7.3
Date: Wed, 04 Jul 2018 14:28:17 +0000
Message-ID: <42952.c402494999@nixpkgs.nixlore.dev>
In-Reply-To: <42952@nixpkgs.nixlore.dev>
References: <42952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42952#issuecomment-402494999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42952&attempt_id=f59cacc3-1f6b-4ca8-8f8a-bff5361b1ba7)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.unbound

Partial log (click to expand)
```
Cannot nix-instantiate `python27Packages.unbound' because:
[31;1merror:[0m attribute 'unbound' in selection path 'python27Packages.unbound' not found

```
