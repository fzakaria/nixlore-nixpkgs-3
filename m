From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Fri, 05 Apr 2019 04:09:24 +0000
Message-ID: <58993.c480141965@nixpkgs.nixlore.dev>
In-Reply-To: <58993@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#issuecomment-480141965
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded [this movie](https://www.youtube.com/watch?v=3Q8QLWT1T28) with youtube-dl, zipped it, built mpv with `nix build '(with import (builtins.fetchTarball { url = "https://github.com/bb010g/nixpkgs/archive/mpv-libarchive-locale.tar.gz"; }) {}; pkgs.mpv.override { archiveSupport = true; })'` and successfully played the movie through the zip file. Does that mean this is working properly?
