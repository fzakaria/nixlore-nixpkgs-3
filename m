From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-control-center: Add mutter to dependencies
Date: Fri, 14 Jun 2019 17:31:32 +0000
Message-ID: <63124.c502197788@nixpkgs.nixlore.dev>
In-Reply-To: <63124@nixpkgs.nixlore.dev>
References: <63124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63124#issuecomment-502197788
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep `GSETTINGS_SCHEMAS_PATH` set from the glib setup-hook that gets added with wrapGAppsHook
