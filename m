From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Mon, 22 Nov 2021 22:53:05 +0000
Message-ID: <10025.c975986645@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-975986645
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `/var/lib/AccountsService/icons/$USER` shows that it will look for the profile picture in `/home/$USER/.face`. Symlinking or putting an image file at this location will make it show up on your lock-screen/account.
