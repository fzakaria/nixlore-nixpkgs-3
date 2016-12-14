From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Not sure how to reproduce) On one of my accounts, Firefox doesn't appear in the Gnome application list
Date: Wed, 14 Dec 2016 03:01:21 +0000
Message-ID: <21113.c266929551@nixpkgs.nixlore.dev>
In-Reply-To: <21113@nixpkgs.nixlore.dev>
References: <21113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21113#issuecomment-266929551
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, my `XDG_DATA_DIRS`
is `/home/falsifian/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share`.

But this only happens on one of my accounts; when I create a new account Firefox appears in the Gnome menu. So somehow I've gotten myself into a strange state.
