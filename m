From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Mon, 08 Oct 2018 02:06:54 +0000
Message-ID: <32730.c427706797@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-427706797
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem also, but `nm-applet` issued warnings about missing hicolor icons when run from a terminal, and installing `hicolor-icon-theme` fixed it.
