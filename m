From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: allow custom nixpkgs path.
Date: Sat, 16 Nov 2019 11:24:11 +0000
Message-ID: <73458.c554628212@nixpkgs.nixlore.dev>
In-Reply-To: <73458@nixpkgs.nixlore.dev>
References: <73458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73458#issuecomment-554628212
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-path seems unnecessary specific. If you want to support this, then I am of the opinion it should listen to `NIX_PATH` instead. That makes me wonder also, why does it not have the same UI as other Nix tools with regard to `NIX_PATH` or `-I`?
