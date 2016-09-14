From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Wed, 14 Sep 2016 13:11:35 +0000
Message-ID: <18535.c247007753@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-247007753
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the one that causes the segfault is `NIX_PROFILES`. Running calibre with:
`NIX_PROFILES= calibre` works.
The same is true if I remove from those my `.nix-profile` folder (`~/.nix-profile`)

If anybody knows how to further investigate this, please let me know
