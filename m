From: "BernardNotarianni" <BernardNotarianni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status needs a default configuration file
Date: Thu, 30 Jul 2015 21:49:09 +0000
Message-ID: <5093.c126502336@nixpkgs.nixlore.dev>
In-Reply-To: <5093@nixpkgs.nixlore.dev>
References: <5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5093#issuecomment-126502336
X-GitHub-Login: BernardNotarianni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @anderspapitto,

I am newbie too with Nixos, but its look like we could try modifying the [installFlags](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/i3/status.nix#L15) used for building i3status.

Might be a good first step into contributing to NixOs :smile:
