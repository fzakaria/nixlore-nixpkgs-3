From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel vanished
Date: Sat, 24 Sep 2016 05:56:47 +0000
Message-ID: <18914.c249347487@nixpkgs.nixlore.dev>
In-Reply-To: <18914@nixpkgs.nixlore.dev>
References: <18914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18914#issuecomment-249347487
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is nixpkgs different from nixos?

Yes it is, nixos include tests and nixpkgs includes some darwin builds.
- `nixos-*` channels expression: https://github.com/NixOS/nixpkgs/blob/master/nixos/release-combined.nix
- `nixpkgs-*` channels expression: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix
