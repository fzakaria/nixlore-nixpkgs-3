From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Tue, 18 Dec 2018 14:12:10 +0000
Message-ID: <51044.c448233544@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-448233544
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M-Gregoire, @Ma27 I might not be the most qualified person, given I don't run a kde environment, but i3 with `desktopManager.gnome.enable = true`.

All I can tell is that every time I start nextcloud-client, a `kwalletd5` is spawned, too, and I don't get asked for a password.
