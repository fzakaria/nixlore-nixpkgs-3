From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk-vnc:_0.9.0_=E2=86=92_1.0.0?=
Date: Thu, 22 Aug 2019 20:48:26 +0000
Message-ID: <67255.c524071390@nixpkgs.nixlore.dev>
In-Reply-To: <67255@nixpkgs.nixlore.dev>
References: <67255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67255#issuecomment-524071390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what it lacks but it is not a production-ready application – it is an [example](https://gitlab.gnome.org/GNOME/gtk-vnc/blob/94377d8716d3b4c7e78d763ac074fa937415fb44/examples/gvncviewer.c) of how to use the library. So it makes sense that during the build system port, they [stopped installing it](https://gitlab.gnome.org/GNOME/gtk-vnc/blob/94377d8716d3b4c7e78d763ac074fa937415fb44/examples/meson.build#L12).
