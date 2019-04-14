From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: hackish script to compare JSON from Guix and Nix
Date: Sun, 14 Apr 2019 12:26:02 +0000
Message-ID: <26105.c482963598@nixpkgs.nixlore.dev>
In-Reply-To: <26105@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105#issuecomment-482963598
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see now that it is just trying to fetch `http://nixos.org/nixpkgs/packages.json.gz` instead of `https://nixos.org/nixpkgs/packages.json.gz`. When using HTTPSConnection for nixos the script is working nicely.
> 
> Seeing the output, is this something that https://repology.org/ also solves?

This was merely a hackish script to provide *something*. Using repology instead makes perfect sense to me.
