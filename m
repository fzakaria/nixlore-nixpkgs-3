From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] phpPackages: update php packages
Date: Sat, 20 Apr 2019 08:11:25 +0000
Message-ID: <59904.c485068808@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904#issuecomment-485068808
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build php71Packages-unit.oci8 php71Packages.oci8 phpPackages-unit.oci8 phpPackages.oci8 php73Packages-unit.oci8 php73Packages.oci8

These failed for me when I did a nix-review of this PR. It also skipped the ones marked as broken. The rest did build locally.
