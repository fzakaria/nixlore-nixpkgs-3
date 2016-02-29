From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libopus doesn't compile
Date: Mon, 29 Feb 2016 12:10:32 +0000
Message-ID: <11232.c190188124@nixpkgs.nixlore.dev>
In-Reply-To: <11232@nixpkgs.nixlore.dev>
References: <11232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11232#issuecomment-190188124
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It passes on Hydra, so using chroot should help: http://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libopus.x86_64-linux
