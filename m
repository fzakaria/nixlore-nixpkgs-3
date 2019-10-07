From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Mon, 07 Oct 2019 23:00:27 +0000
Message-ID: <70535.c539240096@nixpkgs.nixlore.dev>
In-Reply-To: <70535@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#issuecomment-539240096
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I figured as much from the shellhook statement, but I couldn't figure out the incantation to make nix-shell install the data packages.  I tried `nix-shell -p 'geant4 geant4.data` but I receive a big fat error message for my troubles.
