From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default to Gnome
Date: Sun, 10 Jun 2018 14:34:31 +0000
Message-ID: <41797.c396053895@nixpkgs.nixlore.dev>
In-Reply-To: <41797@nixpkgs.nixlore.dev>
References: <41797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41797#issuecomment-396053895
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use GNOME on NixOS now for some weeks and it seams pretty stable and usable. I had issues with Xfce after updating to 18.03 (that i reported, but not fixed as of now).

Since Ubuntu uses GNOME by default now, it might be a good time for us to do the same.

It's important to **use GDM** as of now, since locking the screen don't work with lightdm (also [known](https://github.com/NixOS/nixpkgs/issues/38492#issuecomment-393778977)).

We might want to default to a very lightweight desktop, so it works also on older machines, but it should be stable and usable. Xfce is not. MATE is not modern and i don't think it represents NixOS good.
