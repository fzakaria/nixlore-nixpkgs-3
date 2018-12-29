From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prebuilt lxc/lxd images of nixos?
Date: Sat, 29 Dec 2018 00:55:38 +0000
Message-ID: <43781.c450449889@nixpkgs.nixlore.dev>
In-Reply-To: <43781@nixpkgs.nixlore.dev>
References: <43781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43781#issuecomment-450449889
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, #9735 has some discussion as to the past situation of LXC images of nixos.

Earlier this year I wrote [this hacky walkthrough](https://nixos.wiki/wiki/Proxmox_Linux_Container) to get an LXC container of NixOS going in Proxmox.

As far as support? I don't know if the issues I had with `nixos-rebuild` were specific to how Proxmox works, but it works, if one were to disregard the warnings and errors on rebuild.

I don't know what differences Promox has with other LXC solutions, so I can't really say how much of it applies.

And as far as distributing images *elsewhere*, it's kind of a hassle, just as our iso images aren't distributed and mirrored at many locations. This is because every time the nixos release updates, a new iso image (and container images) have been built for that new update. It would need a constant feed of not-that-long-lived images.
