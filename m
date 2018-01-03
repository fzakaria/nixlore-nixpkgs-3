From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtorrentRasterbar: 1.1.5 -> 1.1.6, switch deluge to libtorrentRasterbar & removed libtorrentRasterbar_1_0
Date: Wed, 03 Jan 2018 23:54:00 +0000
Message-ID: <33402.c355161032@nixpkgs.nixlore.dev>
In-Reply-To: <33402@nixpkgs.nixlore.dev>
References: <33402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33402#issuecomment-355161032
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbittorrent was still using `libtorrentRasterbar_1_0` (breaking eval). 
I bumped the version number and changed the libtorrent version.
