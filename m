From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Official AWS 15.09 AMIs need to be updated with user-data fix
Date: Wed, 09 Mar 2016 15:09:56 +0000
Message-ID: <13628.c194337284@nixpkgs.nixlore.dev>
In-Reply-To: <13628@nixpkgs.nixlore.dev>
References: <13628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13628#issuecomment-194337284
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know of a writeup, but I definitely built them outside of hydra. I don't recall how I did it, but it had something to do with https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/create-amis.sh and https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/ec2/amazon-image.nix.

Also, there are beta 16.03 AMIs up somewhere. Someone posted them to the mailing list yesterday as I recall. Rather than backport, perhaps it's easier to just wait for 16.03 to be released at this point?
