From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: Update SHA and add rev to prevent breakage
Date: Wed, 04 Apr 2018 14:52:10 +0000
Message-ID: <38436.c378628535@nixpkgs.nixlore.dev>
In-Reply-To: <38436@nixpkgs.nixlore.dev>
References: <38436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38436#issuecomment-378628535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38436&attempt_id=94ed63ac-244b-4161-b541-2e8a1a7fec03)

The following builds were skipped because they don't evaluate on aarch64-linux: firmware-linux-nonfree

Partial log (click to expand)
```
Cannot nix-instantiate `firmware-linux-nonfree' because:
[31;1merror:[0m attribute 'firmware-linux-nonfree' in selection path 'firmware-linux-nonfree' not found

```
