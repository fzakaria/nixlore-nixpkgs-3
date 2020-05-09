From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open works on magnet links in terminal, fails from chrome
Date: Sat, 09 May 2020 17:00:32 +0000
Message-ID: <87393.c626205959@nixpkgs.nixlore.dev>
In-Reply-To: <87393@nixpkgs.nixlore.dev>
References: <87393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87393#issuecomment-626205959
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the `transmission-gtk` in `/home/rose/.nix-profile/bin/transmission-gtk` is broken. 

Try removing it: `nix-env --uninstall transmission-gtk`
