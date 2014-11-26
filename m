From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/80] GNOME 3.14
Date: Wed, 26 Nov 2014 13:19:38 +0000
Message-ID: <5052.c64602801@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052#issuecomment-64602801
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem about epiphany and evolution is that they use the gnome-themes-standard Adwaita theme, which has an empty gtk.css, instead of the default gtk theme.
The good news is that on non-nixos apps are themed, I think. The bad news is that I don't know if we have to somehow delete Adwaita from gnome-themes-standard.

Seems like debian has an empty gnome-themes-standard: https://packages.debian.org/sid/amd64/gnome-themes-standard/filelist
