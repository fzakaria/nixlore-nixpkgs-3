From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: 2015-11-09 -> 2019-02-07
Date: Sat, 18 Jan 2020 08:54:51 +0000
Message-ID: <77703.c575880059@nixpkgs.nixlore.dev>
In-Reply-To: <77703@nixpkgs.nixlore.dev>
References: <77703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77703#issuecomment-575880059
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed #55500. With `b40487005223a78c3bb4c300ef6c436b3f6ec1f7` and debian patches:
```nix-build nixos/tests/boot.nix -A biosCdrom```
works just fine.

I think this is good to go for `staging`.
