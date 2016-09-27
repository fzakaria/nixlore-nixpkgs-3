From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix package unavailable: 404 Not found
Date: Tue, 27 Sep 2016 06:10:09 +0000
Message-ID: <19000.c249775011@nixpkgs.nixlore.dev>
In-Reply-To: <19000@nixpkgs.nixlore.dev>
References: <19000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19000#issuecomment-249775011
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working with this command: `nix-env -i /nix/store/356dj8w9171dajl0wq32m41dhg2ngq35-nix-1.11.2` . It was mentioned in another issue #15344 .

But this is really bad. Why not putting the .nixpkgs packages to http://nixos.org/releases/nix/latest/ or at least make it available on Hydra.

And https://nixos.org/wiki/How_to_update_when_Nix_is_too_old_to_evaluate_Nixpkgs seems pointless right now because none of the links are working.
