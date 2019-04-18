From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image with latest kernel & ZFS Support
Date: Thu, 18 Apr 2019 22:25:55 +0000
Message-ID: <58959.c484709852@nixpkgs.nixlore.dev>
In-Reply-To: <58959@nixpkgs.nixlore.dev>
References: <58959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58959#issuecomment-484709852
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this is about the [`_new_kernel`](https://hydra.nixos.org/search?query=_new_kernel) variants which are built on hydra, but not published on the nixos.org website. They are often useful to kickstart an installation with really-new hardware (or yet unmainlined hardware for aarch64) at the tail end of a release. For both 18.03 and 18.09 I've personally recommended that variant of the iso for users which were unable to use the regular LTS iso.

And yes, I do agree, the regular ISOs should be using the latest LTS kernel, as they are currently.
