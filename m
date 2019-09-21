From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.43.0 -> 1.44.5
Date: Sat, 21 Sep 2019 20:36:46 +0000
Message-ID: <65670.c533828520@nixpkgs.nixlore.dev>
In-Reply-To: <65670@nixpkgs.nixlore.dev>
References: <65670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65670#issuecomment-533828520
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pango re-added the PangoFontsetSimple
* https://gitlab.gnome.org/GNOME/pango/issues/417

So hopefully pygtk can build with that commit now.
(probably need to disable a lot of warnings)
