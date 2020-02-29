From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdata: 0.17.11 -> 0.17.12
Date: Sat, 29 Feb 2020 21:02:32 +0000
Message-ID: <81331.c592994249@nixpkgs.nixlore.dev>
In-Reply-To: <81331@nixpkgs.nixlore.dev>
References: <81331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81331#issuecomment-592994249
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, looking at their reasoning, https://gitlab.gnome.org/GNOME/libgdata/issues/1, it seems like the liboauth is mostly unused and deprecated (gnome-online-accounts have its own Oauth2 support). I suggest we disable it. (the other changes looks trivial: https://gitlab.gnome.org/GNOME/libgdata/-/commit/6fd85102e7dcf7414000264a263465ba5cb894e4).
