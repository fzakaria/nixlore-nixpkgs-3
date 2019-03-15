From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davmail crash on startup on master
Date: Fri, 15 Mar 2019 00:19:22 +0000
Message-ID: <57673.c473113542@nixpkgs.nixlore.dev>
In-Reply-To: <57673@nixpkgs.nixlore.dev>
References: <57673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57673#issuecomment-473113542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already mentioned on IRC, I can't reproduce this, it launches just fine for me.

What does `nix-instantiate --eval '<nixpkgs/nixos>' -A pkgs.glibc.name` evaluate to for you? It's "glibc-2.27" for me.
