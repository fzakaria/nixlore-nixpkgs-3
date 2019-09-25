From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Wed, 25 Sep 2019 12:02:44 +0000
Message-ID: <68608.c534988625@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-534988625
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-music` and `totem` crashes on startup, reverting `grilo-plugins` to 0.3.9 fixes the issue. Both programs crash in `insert_key_mapping () from /nix/store/ldzbj98xp3z0phbmmp7drvf49xrdrsf1-grilo-plugins-0.3.10/lib/grilo-0.3/libgrltracker.so`.
