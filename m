From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Mon, 01 Jan 2018 23:55:21 +0000
Message-ID: <33282.c354685811@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-354685811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME users, at least, already have `~/.config/user-dirs.dirs` generated in their profile by the [GNOME module](https://github.com/NixOS/nixpkgs/blob/1a69b2029fa1012ff9ffdd826bd88a3f7eabc1df/nixos/modules/services/x11/desktop-managers/gnome3.nix#L165). That would override the XDG module.
