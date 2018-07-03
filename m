From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools needs to be updated
Date: Tue, 03 Jul 2018 23:44:51 +0000
Message-ID: <32782.c402322193@nixpkgs.nixlore.dev>
In-Reply-To: <32782@nixpkgs.nixlore.dev>
References: <32782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32782#issuecomment-402322193
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK but I haven't checked recently.  Should be easy to check by anyone at a computer w/Nix-- simplest check should be looking at the glibc version in the bootstrap tools we're using.

Or just git log on the nix expressions that contain the bootstrap urls used :).
