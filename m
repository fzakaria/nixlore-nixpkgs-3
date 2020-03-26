From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rygel module needs to link /etc/rygel.conf
Date: Thu, 26 Mar 2020 00:42:32 +0000
Message-ID: <83108.c604163306@nixpkgs.nixlore.dev>
In-Reply-To: <83108@nixpkgs.nixlore.dev>
References: <83108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83108#issuecomment-604163306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need at least `environment.etc."rygel.conf" = "${pkgs.gnome3.rygel}/etc/rygel.conf"`.

Having it configurable would be even better.

We would need to research what good defaults are.
