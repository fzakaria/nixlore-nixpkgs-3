From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Gnome 3.34.1 staging
Date: Sun, 13 Oct 2019 18:00:25 +0000
Message-ID: <71022.c541441525@nixpkgs.nixlore.dev>
In-Reply-To: <71022@nixpkgs.nixlore.dev>
References: <71022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71022#issuecomment-541441525
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side note: if you work on these, you might be interested also in [5e9bf0f](https://github.com/NixOS/nixpkgs/commit/5e9bf0f0)

It's used for pkgconfig
* https://gitlab.gnome.org/GNOME/tracker/blob/2.3.0/meson.build#L189

so I guess I'll move it to `nativeBuildInputs`.
I presume master has already been merged into staging?

Edit: did this in 1905ae3cc9721790efc8263b46b6bd6b56c7c6e7
