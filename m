From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-session: always run /etc/set-environment on startup
Date: Sun, 06 Oct 2019 14:09:02 +0000
Message-ID: <70501.c538750705@nixpkgs.nixlore.dev>
In-Reply-To: <70501@nixpkgs.nixlore.dev>
References: <70501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70501#issuecomment-538750705
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there's a patch upstream where they copy the same spawn_session code in GDM to gnome-session
https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/core/gdm/reset-environment.patch
https://gitlab.gnome.org/GNOME/gnome-session/merge_requests/24/diffs
