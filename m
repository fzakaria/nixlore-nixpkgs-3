From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gnome-3.34
Date: Thu, 12 Sep 2019 15:26:39 +0000
Message-ID: <68318.c530878341@nixpkgs.nixlore.dev>
In-Reply-To: <68318@nixpkgs.nixlore.dev>
References: <68318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68318#issuecomment-530878341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe because of https://gitlab.gnome.org/GNOME/mutter/merge_requests/460 we need to get a security wrapper on `gnome-shell` in `services.gnome3.core-shell` and patch all the paths in the package for it.
