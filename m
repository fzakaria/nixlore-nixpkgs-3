From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenJDK cannot be installed because of strange file collision
Date: Fri, 29 Jan 2016 14:54:33 +0000
Message-ID: <1535.c176794562@nixpkgs.nixlore.dev>
In-Reply-To: <1535@nixpkgs.nixlore.dev>
References: <1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1535#issuecomment-176794562
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting this same error message. Fresh install of Nix 16. Could it have regressed?

This happens when I run 
nix-env -iA nixos.openjdk

but not when I dun
nix-env -iA nixos.jdk

Though those both say they point to openjdk-8
