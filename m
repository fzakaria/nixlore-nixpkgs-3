From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve documentation on how to generate NixOS ISO
Date: Mon, 16 Jan 2017 07:19:49 +0000
Message-ID: <21840.c272789770@nixpkgs.nixlore.dev>
In-Reply-To: <21840@nixpkgs.nixlore.dev>
References: <21840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21840#issuecomment-272789770
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that works.
### Outcome
* the folder of nixpkgs needs to be write-able
* NIXOS_CONFIG is ignored and not needed for the given command
* _own_ means your own ISO image of NixOS and has nothing to do with my own configuration.nix
* passing more than one NixOS module is not possible from command line
