From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot option
Date: Fri, 16 Nov 2018 05:19:40 +0000
Message-ID: <34033.c439285266@nixpkgs.nixlore.dev>
In-Reply-To: <34033@nixpkgs.nixlore.dev>
References: <34033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34033#issuecomment-439285266
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I run `nixos-enter` after `nixos-install` from a working NixOS in order to prepare a fresh, runnable NixOS tree for transfer to a different machine. (I also manually create `/tmp` because of #39140.)
