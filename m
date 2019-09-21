From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sat, 21 Sep 2019 22:49:12 +0000
Message-ID: <68608.c533835451@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-533835451
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the meson port on libpeas caused some issues with midori.
I made it similar to how it was before with https://github.com/NixOS/nixpkgs/pull/68608/commits/53bfd2c7ec149a2f7e2b150db5657760419cbe38.
