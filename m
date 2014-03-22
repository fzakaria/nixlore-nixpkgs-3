From: "zopa" <zopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newsbeuter: Update to 2.8
Date: Sat, 22 Mar 2014 22:05:06 +0000
Message-ID: <1937.c38365685@nixpkgs.nixlore.dev>
In-Reply-To: <1937@nixpkgs.nixlore.dev>
References: <1937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1937#issuecomment-38365685
X-GitHub-Login: zopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VisualBoyAdvance thing is a mistake; thanks for the catch. 

I commented it out because it wouldn't build for me (and [Hydra](http://hydra.nixos.org/search?query=VisualBoyAdvance) seems to agree that it has issues), and it was keeping me from testing with nix-build. But even if that's a real issue it would obviously be a separate pull request. 

I've rolled back the VisualBoy change, so this should be good to merge.
