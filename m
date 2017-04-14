From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GTK3 by default in Firefox and Thunderbird
Date: Fri, 14 Apr 2017 12:41:59 +0000
Message-ID: <24787.c294147265@nixpkgs.nixlore.dev>
In-Reply-To: <24787@nixpkgs.nixlore.dev>
References: <24787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24787#issuecomment-294147265
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by `wrapGAppsHook` maybe (BTW recently I needed to install `gnome3.gnome_themes_standard` to get Adwaita on XFCE back; it was there before. Don't think it's a bug though).
