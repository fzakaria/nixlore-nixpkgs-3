From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs is increasing with each Haskell LTS release for 400+ Kb
Date: Fri, 22 Apr 2016 17:09:43 +0000
Message-ID: <14897.c213515635@nixpkgs.nixlore.dev>
In-Reply-To: <14897@nixpkgs.nixlore.dev>
References: <14897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14897#issuecomment-213515635
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember there was a discussion about having only revision and checksum of a Hackage snapshot inside Nixpkgs and building `hackage-packages.nix` on Hydra instead (and using Nix's import-from-derivation). Was there some sort of conclusion reached?
