From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Thu, 07 May 2020 18:42:25 +0000
Message-ID: <87206.c625429879@nixpkgs.nixlore.dev>
In-Reply-To: <87206@nixpkgs.nixlore.dev>
References: <87206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206#issuecomment-625429879
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Since you where so helpful the other day. Do you have any idea what we can do about issue 2? I understand the urge of the package authors to include the nix store paths in there bash-script, but maintaining that script is configuration-common.nix is not a nice solution. Not sure what the best solution here is.
Kinda sad, that the authors embracing nix so much actually makes problem with including the package into nixpkgs.^^
