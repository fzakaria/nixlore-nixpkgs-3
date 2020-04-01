From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current ghc-8.8.3 has been corrupted in Hydra cache
Date: Wed, 01 Apr 2020 15:38:10 +0000
Message-ID: <83971.c607323944@nixpkgs.nixlore.dev>
In-Reply-To: <83971@nixpkgs.nixlore.dev>
References: <83971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83971#issuecomment-607323944
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have to assume based on what we're seeing this was local corruption somehow, is that wrong? I'm thinking an error in the CDN part would be caught by a signature check. Given the stability of the hashes across a wide number of locations, I'm thinking that leaves us with only local corruption as an option. Any other opinions?
