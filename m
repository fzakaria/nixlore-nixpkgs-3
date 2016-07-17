From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding an incorrect(?) fileSystem."/foo/bar" with fsType "bindfs" results in a killed SSH connection
Date: Sun, 17 Jul 2016 20:36:29 +0000
Message-ID: <17047.c233202558@nixpkgs.nixlore.dev>
In-Reply-To: <17047@nixpkgs.nixlore.dev>
References: <17047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17047#issuecomment-233202558
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I applied "nofail" (before you mentioned it, but thanks for mentioning it). 

I think "critical" is everything which is required to modify `/etc/nixos/configuration.nix` by default. If that were the case I would have never needed to learn about the nofail systemd concept. 

The people who want more control could then set those options.
