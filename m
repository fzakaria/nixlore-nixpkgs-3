From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: building HEAD w/ changes to libglvnd
Date: Fri, 26 Jul 2019 23:57:30 +0000
Message-ID: <65441.c515631893@nixpkgs.nixlore.dev>
In-Reply-To: <65441@nixpkgs.nixlore.dev>
References: <65441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65441#issuecomment-515631893
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's as simple as changing a `rm` to `rm -f` in mesa's derivation, though that's a bit of a lazy hammer. I've also had to update `mesa-glu` as well.
