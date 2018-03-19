From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Mon, 19 Mar 2018 19:55:01 +0000
Message-ID: <36893.c374348977@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-374348977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache seems to be built but not installed: https://github.com/GNOME/gdk-pixbuf/blob/e48c4d5d69bed5b93a1cc63df21ff97dcecc658c/gdk-pixbuf/meson.build#L235-L242

We might need to run `gdk-pixbuf-query-loaders --update-cache` in `postInstall`.
