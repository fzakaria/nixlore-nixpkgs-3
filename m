From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sat, 04 Aug 2018 21:36:05 +0000
Message-ID: <39871.c410479079@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410479079
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good job! I opened a [merge request](https://gitlab.gnome.org/GNOME/gdm/merge_requests/27) with the `XDG_DATA_DIRS` patch against GDM as discussed. Can confirm it works even with the patch: https://github.com/jtojnar/nixpkgs/commits/gnome-upstream-wayland
