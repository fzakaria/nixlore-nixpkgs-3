From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 06:53:21 +0000
Message-ID: <14634.c209260089@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209260089
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berdario I see. Maybe of interest to you is `nix-shell -I nixpkgs=/path/to/repo`
I'm building packages in a chroot. 

This is an interesting problem. Do you have any packageOverrides in your `$HOME/.nixpkgs/config.nix`?
