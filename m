From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE is slow and missing icons in current unstable channel
Date: Sat, 07 May 2016 22:46:28 +0000
Message-ID: <15174.c217673566@nixpkgs.nixlore.dev>
In-Reply-To: <15174@nixpkgs.nixlore.dev>
References: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174#issuecomment-217673566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely you need

``` nix
let # to fix highlighting
  udev.packages = [ pkgs.libmtp.out ];
```
