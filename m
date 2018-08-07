From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Tue, 07 Aug 2018 07:32:23 +0000
Message-ID: <43852.c410962469@nixpkgs.nixlore.dev>
In-Reply-To: <43852@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#issuecomment-410962469
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might also be used in the strongswan-swanctl module which also [uses durations](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix#L194). I even added a [TODO](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix#L83) to check for the correct duration format.
