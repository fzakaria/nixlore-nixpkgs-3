From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Fri, 19 Dec 2014 19:48:33 +0000
Message-ID: <5391.c67687665@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67687665
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have running VM, nixos-rebuild, then when all the services are restarting the freeze happens. I previously noticed it was waiting for vboxnet0 to become unused but after a while it freezes.
