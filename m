From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midori: add adwaita-icon-theme for fallback
Date: Thu, 05 Dec 2019 22:34:22 +0000
Message-ID: <75065.c562349076@nixpkgs.nixlore.dev>
In-Reply-To: <75065@nixpkgs.nixlore.dev>
References: <75065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75065#issuecomment-562349076
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I did have a theme but it looks like it was the KDE breeze theme which doesn't seem to work with midori. Adding gnome3.adwaita-icon-theme to environment.systemPackages fixes it.
