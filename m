From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] rpm: 4.13.0-rc1 -> 4.13.0.1
Date: Mon, 03 Apr 2017 17:20:22 +0000
Message-ID: <24421.c291211575@nixpkgs.nixlore.dev>
In-Reply-To: <24421@nixpkgs.nixlore.dev>
References: <24421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24421#issuecomment-291211575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added `binutils` into the inputs (as their headers aren't in by default), I instead got:
```
/nix/store/ix8rjd35ki0rwdvrjqjxlv2xqmyp6z4k-binutils-2.28-dev/include/bfd.h:35:2: error: #error config.h must be included before this header
 #error config.h must be included before this header
```
