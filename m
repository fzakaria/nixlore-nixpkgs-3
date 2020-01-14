From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: 1.9 -> 1.10
Date: Tue, 14 Jan 2020 02:00:13 +0000
Message-ID: <77654.c573962619@nixpkgs.nixlore.dev>
In-Reply-To: <77654@nixpkgs.nixlore.dev>
References: <77654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77654#issuecomment-573962619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it breaks everything though:

```
[0 built (3 failed), 92 copied (638.4 MiB), 173.5 MiB DL]
error: build of '/nix/store/2n026f74l05x27nwhjz8f7n7jhbdrjn6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77654
12 package failed to build:
deeptools python27Packages.HTSeq python27Packages.cnvkit python27Packages.pysam python37Packages.HTSeq python37Packages.cnvkit python37Packages.pysam python38Packages.HTSeq python38Packages.cnvkit python38Packages.pysam tebreak truvari

1 package were built:
samtools
```
