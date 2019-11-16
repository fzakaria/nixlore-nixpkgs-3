From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: allow custom nixpkgs path.
Date: Sat, 16 Nov 2019 14:02:55 +0000
Message-ID: <73458.c554640243@nixpkgs.nixlore.dev>
In-Reply-To: <73458@nixpkgs.nixlore.dev>
References: <73458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73458#issuecomment-554640243
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-path seems unnecessary specific. If you want to support this, then I am of the opinion it should listen to `NIX_PATH` instead. That makes me wonder also, why does it not have the same UI as other Nix tools with regard to `NIX_PATH` or `-I`?

Generalizing this and nixos-path into passing arbitrary -I paths is a nice idea, but it would break compatibility. Do we want that?
