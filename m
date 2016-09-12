From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Mon, 12 Sep 2016 02:55:51 +0000
Message-ID: <14472.c246232561@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-246232561
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured they would be executed _only_ on package installations.  Unlike a regular distro, we know those are the only times that new man pages can be introduced.  We should be able to put the output in the nix store rather than under `/var`.  Though as far as I can tell this is likely to require patching `mandb`.  :-(
