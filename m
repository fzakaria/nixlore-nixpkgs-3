From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-8.24: ARM patch hash out of date [does not affect master]
Date: Thu, 15 Dec 2016 15:15:08 +0000
Message-ID: <21179.c267352196@nixpkgs.nixlore.dev>
In-Reply-To: <21179@nixpkgs.nixlore.dev>
References: <21179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21179#issuecomment-267352196
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 cheers. Thought it might be that but wanted to make sure.

@joachifm unfortunately, I need to build from 15.09 in order to accomplish exactly that.

I'm attempting to get NixOS set up on my Raspbery Pi 2. The only SD card image available is the one on the [wiki][image], which is built from a nixpkgs near version 15.06 or so. Since cache.nixos.org doesn't host ARM builds, most things have to be built from source, and due to the low power processor in the Pi a nixos-rebuild can take several hours. Annoyingly, the version of Nix in the SD card image is too old to evaluate 16.09, so at the least I have to use an earlier release as a stepping stone to get a newer version of Nix.

[image]: https://nixos.org/wiki/Raspberry_Pi_2#Download
