From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cross-compile support
Date: Mon, 18 Mar 2019 06:05:47 +0000
Message-ID: <4963.c473781466@nixpkgs.nixlore.dev>
In-Reply-To: <4963@nixpkgs.nixlore.dev>
References: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963#issuecomment-473781466
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I don't have that board available, but https://github.com/bgamari/mcbin.nix/blob/master/configuration.nix#L22 was really helpful to see how to get cross-compiled packages in a NixOS configuration. What I got is: Beaglebone Green, RPi 2, NanoPi M4, Odroid C1+, Odroid C2, RPi Zero.
I'll go try it on one of those & see!
NOTE: I can't build your repo because `hardware-configuration.nix` isn't committed, but it's a good inspiration.
