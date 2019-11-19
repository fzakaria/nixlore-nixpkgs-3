From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs.nix-info -c nix-info -m: Assertion `size_ < capacity_' failed
Date: Tue, 19 Nov 2019 01:19:22 +0000
Message-ID: <72034.c555286867@nixpkgs.nixlore.dev>
In-Reply-To: <72034@nixpkgs.nixlore.dev>
References: <72034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72034#issuecomment-555286867
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe worth adding: I currently have multiple machines on nixos-unstable that in their current setup use multiple channels and have other automation built with `nix run`. Rather than switch that back to using `nix-shell` I'm using the 19.09 version of Nix (2.3) on these machines, which seems to be working fine as I have yet to investigate changed in 2.3.1 and rely on those changes.
