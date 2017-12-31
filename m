From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDK_PIXBUF_MODULE_FILE should not be set in DE modules (KDE, Xfce)
Date: Sun, 31 Dec 2017 05:26:27 +0000
Message-ID: <33231.c354586109@nixpkgs.nixlore.dev>
In-Reply-To: <33231@nixpkgs.nixlore.dev>
References: <33231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33231#issuecomment-354586109
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, these things should be done in the derivation (for an example, see [nautilus](https://github.com/NixOS/nixpkgs/blob/0dd6bd214da0b3ec79400a2910a0ca0a580eccf8/pkgs/desktops/gnome-3/core/nautilus/default.nix#L20-L24)), possibly in some more automated way.
