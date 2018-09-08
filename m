From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: unable to use/display desktop icons
Date: Sat, 08 Sep 2018 14:41:56 +0000
Message-ID: <27562.c419646903@nixpkgs.nixlore.dev>
In-Reply-To: <27562@nixpkgs.nixlore.dev>
References: <27562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27562#issuecomment-419646903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they probably did patch GNOME Shell to re-add the icons.

If you want to do the same, you can create an [overlay](https://nixos.org/nixpkgs/manual/#chap-overlays). Nixpkgs aims to provide as vanilla packages as possible.
