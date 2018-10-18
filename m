From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: gio, gvfs-open and gnome-open are all absent
Date: Thu, 18 Oct 2018 20:50:43 +0000
Message-ID: <48677.c431158072@nixpkgs.nixlore.dev>
In-Reply-To: <48677@nixpkgs.nixlore.dev>
References: <48677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48677#issuecomment-431158072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gio` program needs to be installed manually by adding `glib.dev` – apps should work without it installed, so I would call that Chromium packaging bug.

`gvfs-open` is deprecated and will be removed in https://github.com/NixOS/nixpkgs/pull/45950

Not sure what `gnome-open` is.
