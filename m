From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-music: 3.34.2 -> 3.34.3
Date: Tue, 07 Jan 2020 11:04:10 +0000
Message-ID: <77070.c571540918@nixpkgs.nixlore.dev>
In-Reply-To: <77070@nixpkgs.nixlore.dev>
References: <77070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77070#issuecomment-571540918
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs without any obvious problems. News:

* Fix various crashes due to regressions during the 3.34 core rewrite
* Restore keyboard shortcut to open help

Bugs fixed:
 Switching to playlist gives an empty view (#348)
 Disable play action on empty playlists to prevent a crash (#354)
 Music crashes when media key "play" is pressed while no song is selected (#355)
 Crash when pressing Alt+LeftKey in searchview (#357)

Thanks to our contributors this release:
 Jean Felder
 Marinus Schraal

Added translations:
 Malay

Translations updated:
 Chinese (Taiwan)
 Ukrainian
