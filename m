From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Mon, 22 Aug 2016 13:22:50 +0000
Message-ID: <17810.c241410615@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-241410615
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's two separate issues.
1. nVidia settings giving an error regarding profiles: I have that too and my system works fine.
2. NVIDIA Optimus issues: I don't own hardware that has that mixed Intel\nVidia hardware but I can point you to: _nixos/modules/services/hardware/nvidia-optimus.nix_ and _nixos/modules/hardware/video/bumblebee.nix_. I think it comes down to using bumblebee instead of nvidia and intel while making sure that service is running to switch between display modes... But don't quote on that :D
