From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: 1.6.0 -> 1.7.2
Date: Wed, 24 Jun 2020 11:17:43 +0000
Message-ID: <88598.c648759083@nixpkgs.nixlore.dev>
In-Reply-To: <88598@nixpkgs.nixlore.dev>
References: <88598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88598#issuecomment-648759083
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look mostly okay but gsettings changes are always suspect:

* https://github.com/flatpak/xdg-desktop-portal-gtk/releases/tag/1.7.0
* https://github.com/flatpak/xdg-desktop-portal-gtk/releases/tag/1.7.1

Source code changes look reasonable, though, we already include `gsettings-desktop-schemas` for the animations.

* https://github.com/flatpak/xdg-desktop-portal-gtk/compare/1.6.0...1.7.1
