From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Wed, 16 Mar 2016 03:00:28 +0000
Message-ID: <7696.c197128623@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-197128623
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie 
The beta driver is currently just an alias to the default driver.
https://github.com/NixOS/nixpkgs/blob/2ac4dba0fb4d82d526ece4d99937330b428ccbf5/pkgs/top-level/all-packages.nix#L10643
