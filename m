From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Mon, 17 Sep 2018 22:00:32 +0000
Message-ID: <32730.c422186165@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-422186165
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hicolor-icon-theme` does not really contain any icons, and `gnome2.gnome_icon_theme` is extremely outdated, possibly not containing the needed icons. Can you try installing `gnome3.adwaita-icon-theme` or some other modern theme?
