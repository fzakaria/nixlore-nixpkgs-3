From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 00:30:56 +0000
Message-ID: <26250.c305047203@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305047203
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat no, couldn't get it to work. For the default (4.x something i think) I got errors related to the mtrr_add and mtrr_del symbols (think it's the same as [this](https://bugs.archlinux.org/task/47092)), and for 3.10 (boot.kernelPackages = pkgs.linuxPackages_3_10;) sddm failed seemingly due to opengl problems. Got something like "opengl version mismatch". This was an old computer and I don't need the native driver that badly so at that point I gave up. 

(The card is NVIDIA Quadro NVS 110M)
