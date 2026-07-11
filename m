From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: fix missing sidebar icons on macOS
Date: Sat, 11 Jul 2026 09:56:42 +0000
Message-ID: <514651.rc3563902319@nixpkgs.nixlore.dev>
In-Reply-To: <514651.rc3204698965@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev> <514651.rc3204698965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651#discussion_r3563902319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260711095642.5Pyypr1TLveFighys7Ps1cLKiBHLd6nhDYq32ox1Ae8@z>

> diff --git a/pkgs/by-name/gd/gdk-pixbuf/queryloaders-darwin-dylib.patch b/pkgs/by-name/gd/gdk-pixbuf/queryloaders-darwin-dylib.patch

Should be fixed in librsvg instead https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1049
