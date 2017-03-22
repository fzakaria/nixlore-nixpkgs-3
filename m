From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine unbootable with ati_unfree driver
Date: Wed, 22 Mar 2017 20:51:29 +0000
Message-ID: <24210.c288535439@nixpkgs.nixlore.dev>
In-Reply-To: <24210@nixpkgs.nixlore.dev>
References: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210#issuecomment-288535439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from pkgs/os-specific/linux/ati-drivers/default.nix:

```
# This derivation requires a maximum of gcc49, Linux kernel 4.1 and xorg.xserver 1.17
# and will not build or run using versions newer
```

I do not have ATI cards, so I cannot help here.
