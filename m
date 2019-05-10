From: "attente" <attente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Fri, 10 May 2019 12:51:07 +0000
Message-ID: <61145.c491277556@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-491277556
X-GitHub-Login: attente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can alternatively be reproduced with `boot.kernelPackages = pkgs.linuxPackages_latest;` and `virtualisation.lxd.enable = true;`. I've removed the second part as a workaround.
