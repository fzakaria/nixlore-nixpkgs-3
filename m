From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtorrentRasterbar: 1.1.5 -> 1.1.6, switch deluge to libtorrentRasterbar & removed libtorrentRasterbar_1_0
Date: Sun, 18 Mar 2018 21:29:18 +0000
Message-ID: <33402.c374049855@nixpkgs.nixlore.dev>
In-Reply-To: <33402@nixpkgs.nixlore.dev>
References: <33402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33402#issuecomment-374049855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.1.6 makes global bandwidth limits in Deluge not work anymore, see https://forum.deluge-torrent.org/viewtopic.php?p=227823

I'm therefore using an older version of nixpkgs before the boost upgrade to have a deluge with bandwidth limits. I'm hoping upstream fixes this asap, master doesn't currently work either (gives a runtime error). See https://github.com/Infinisil/system/commit/d6a1af07131a9dd5fe3252f5b67f0ced18ba509c
