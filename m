From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS base images seem awfully big
Date: Mon, 05 Jan 2015 01:06:34 +0000
Message-ID: <5581.c68658298@nixpkgs.nixlore.dev>
In-Reply-To: <5581@nixpkgs.nixlore.dev>
References: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68658298
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have similar issues while woking on service abstraction layer
docker. We should start doing something on reducing the size of the
packages with multiple outputs.

Nixos is currently not best tunned for small space usage. The real question
might be what we, as developers/maintainers, could do to reduce the size of
the packages?
On Jan 4, 2015 10:39 PM, "Jascha Geerds" notifications@github.com wrote:

> Python is required to generate boot entries on UEFI/gummiboot machines:
> 
> https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py
> 
> ## 
> 
> Jascha Geerds
> jg@ekby.de
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68650319.
