From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.extraModulePackages = [ pkgs.linuxPackages.nvidia_x11 ] fails to build
Date: Mon, 16 Sep 2019 18:14:11 +0000
Message-ID: <68931.c531894079@nixpkgs.nixlore.dev>
In-Reply-To: <68931@nixpkgs.nixlore.dev>
References: <68931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68931#issuecomment-531894079
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears that 

> extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];

succeeds. We should probably document that version instead of the former?
