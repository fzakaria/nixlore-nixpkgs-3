From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Wed, 21 Mar 2018 11:48:05 +0000
Message-ID: <33903.c374911059@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-374911059
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I did not had time to look at this for a while. Squashing into less commits would be a good start.
There also several out-commented packages in `pkgs/top-level/lua-packages.nix` and also references to your /home that needs to be removed. If you could also fix the merge conflicts, I can take a look at potential breakages. Master should not trigger more rebuilds then unstable - You can use hydra to check if a certain commit is finished with building: https://hydra.nixos.org/jobset/nixpkgs/trunk
