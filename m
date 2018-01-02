From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Tue, 02 Jan 2018 07:23:49 +0000
Message-ID: <33282.c354713401@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-354713401
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `xdg-user-dirs-update` command, executed in the GNOME session script you are referring to, reads the `user-dirs.defaults` file, translates it if needed and places it in `~/.config/user-dirs.dirs`. Yes, this is exactly what I am talking about.

If `etc/xdg/user-dirs.defaults` can be customized, then the GNOME session script would copy the customized one.
