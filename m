From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Fri, 31 May 2019 11:25:56 +0000
Message-ID: <62289.c497675422@nixpkgs.nixlore.dev>
In-Reply-To: <62289@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#issuecomment-497675422
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ngerstle-cognite Well, the all-packages.nix is kinda required, otherwise it's not addressable as an attribute.

Also, if you look in CONTRIBUTING.md there's a link named "submit changes to nixpkgs" which goes to the manual: https://nixos.org/nixpkgs/manual/#chap-submitting-changes

The manual states (among other things): `Make sure it's in pkgs/top-level/all-packages.nix`
