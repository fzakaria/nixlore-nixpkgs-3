From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Thu, 18 Apr 2024 21:24:52 +0000
Message-ID: <81418.c2065348952@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2065348952
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plaso and its dependencies don't seem to be in the above list, while being listed in https://github.com/AkechiShiro/arewehackersyet

I intend to create a new PR related to it; with efforts to date as per: https://github.com/NixOS/nixpkgs/pull/232046 (but more changes that resolve issues such as use of doCheck tracked in my personal configs + hydra: https://github.com/JayRovacsek/nix-config/blob/main/packages/python/plaso/default.nix / https://hydra.rovacsek.com/build/15435)

Are we happy to add it to this issue under forensics? 

Edit; if okay to add to the issue; I'm happy to continue efforts or enable someone else to utilise what I'd created to date
