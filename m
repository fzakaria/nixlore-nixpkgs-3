From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 3.3.10 -> 3.3.11
Date: Fri, 10 Mar 2017 20:59:35 +0000
Message-ID: <23703.c285783052@nixpkgs.nixlore.dev>
In-Reply-To: <23703@nixpkgs.nixlore.dev>
References: <23703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23703#issuecomment-285783052
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build. 

> Glib enabled.
GTK theme support cannot be enabled due to functionality tests!
 Turn on verbose messaging (-v) to ./configure to see the final report.
 If you believe this message is in error you may use the continue
 switch (-continue) to ./configure to continue.
builder for ‘/nix/store/91vjs9qxpfw8adj9b18zws9c0y06nb8j-qtbase-5.7.1.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/wjcb18i0a4bab64wy728d2xfk0fpiyl6-qbittorrent-3.3.11.drv’: 1 dependencies couldn't be built
