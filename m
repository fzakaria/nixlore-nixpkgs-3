From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers does not build with kernel 4.6
Date: Fri, 02 Sep 2016 15:18:11 +0000
Message-ID: <18202.c244404751@nixpkgs.nixlore.dev>
In-Reply-To: <18202@nixpkgs.nixlore.dev>
References: <18202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18202#issuecomment-244404751
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add a simple conditional, e.g. similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/perf.nix#L19
