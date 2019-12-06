From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp / xournal++ crashes at startup
Date: Fri, 06 Dec 2019 06:31:30 +0000
Message-ID: <63715.c562450976@nixpkgs.nixlore.dev>
In-Reply-To: <63715@nixpkgs.nixlore.dev>
References: <63715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63715#issuecomment-562450976
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `gnome3.adwaita-icon-theme` as per #63089 fixed it for me (but I tried `hicolor-icon-theme` first, which didn't). Though crashing is by no means a good or descriptive way to tell the user to install icons. I wonder if there is a fallback icon (not an icon set, just a single one) we could bundle with things to stop this
