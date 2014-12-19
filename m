From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding virtualbox while a virtual machine is running results into a freeze (of the host)
Date: Fri, 19 Dec 2014 14:43:35 +0000
Message-ID: <5391.c67646041@nixpkgs.nixlore.dev>
In-Reply-To: <5391@nixpkgs.nixlore.dev>
References: <5391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5391#issuecomment-67646041
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric @Fuuzetsu when does the hang happen? You run nixos-rebuild, it builds, activates and then the system hangs?

I presume the update rebuilt kernel modules for the same kernel version and somehow the are being loaded/not being loaded in the kernel?
