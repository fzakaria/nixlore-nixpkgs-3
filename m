From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sat, 14 Mar 2020 15:26:51 +0000
Message-ID: <81626.c599079417@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599079417
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both weston and xdg-desktop-portal needs pipewire-0.2, looking at the makefile for xdg-desktop-portal-kde it should work with both. There's a [pre-release](https://github.com/flatpak/xdg-desktop-portal/releases/tag/1.7.0) for xdg-desktop-portal which ports it to 0.3.
