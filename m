From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome tweak tool doesn't allow for installing shell extensions
Date: Wed, 06 Feb 2019 00:22:10 +0000
Message-ID: <49759.c460857606@nixpkgs.nixlore.dev>
In-Reply-To: <49759@nixpkgs.nixlore.dev>
References: <49759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49759#issuecomment-460857606
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear Gnome Software only supports installing and removing *not* updating:

* https://gitlab.gnome.org/GNOME/gnome-software/issues/380

Tweak only supports enable/disable. Not updating as well.

Looks like the only mechanism to update is via the chrome gnome shell.
