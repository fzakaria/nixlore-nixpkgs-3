From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Sat, 02 Apr 2022 18:41:14 +0000
Message-ID: <78031.c1086699223@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-1086699223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue, I can rebuild if I remove this from my config
`kernelPackages = pkgs.linuxPackages_latest;`

maybe it is possible to override parameter?
