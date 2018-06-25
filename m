From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Mon, 25 Jun 2018 09:49:08 +0000
Message-ID: <32588.c399895692@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-399895692
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rardiol: did you try different kernel versions with your current nixos channel/checkout? did you take a look at `boot.initrd.kernelModules` vs `boot.initrd.availableKernelModules` as i described above? 

it could help if you'd tell us which revision you were on before and after you updated ;)

cheers, iker
