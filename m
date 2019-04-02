From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 02 Apr 2019 19:13:31 +0000
Message-ID: <57027.c479154555@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-479154555
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-networking update should fix the telepathy-idle CPU usage issue.

GNOME Builder format issues can be fixed by `NIX_CFLAGS_COMPILE = [ "-Wno-format" "-Wno-format-security" ];` but the syntax error only seems to be resolvable by upgrading to GCC 8. I opened an [issue](https://gitlab.gnome.org/GNOME/gnome-builder/issues/868).
