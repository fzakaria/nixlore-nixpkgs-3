From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.resolutions does not apply in qemu VMs
Date: Mon, 12 Sep 2016 11:55:08 +0000
Message-ID: <18523.c246324977@nixpkgs.nixlore.dev>
In-Reply-To: <18523@nixpkgs.nixlore.dev>
References: <18523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18523#issuecomment-246324977
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also print the output of `xrandr` on the guest? Maybe it can not use the resolution you specified.
