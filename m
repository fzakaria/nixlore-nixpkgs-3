From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox kernel driver fail to build
Date: Mon, 09 Dec 2019 16:27:16 +0000
Message-ID: <74916.c563318497@nixpkgs.nixlore.dev>
In-Reply-To: <74916@nixpkgs.nixlore.dev>
References: <74916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74916#issuecomment-563318497
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround is not to use the latest kernel packages:

```
- boot.kernelPackages = pkgs.linuxPackages_latest;
+ #boot.kernelPackages = pkgs.linuxPackages_latest;
```
