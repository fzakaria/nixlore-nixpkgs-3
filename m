From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Tue, 14 Jan 2020 08:01:42 +0000
Message-ID: <75160.c574052136@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-574052136
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj given [the following powerline-fonts package](http://paste.awesom.eu/raw/fzKz) and this i3 font config: `font pango:Terminess Powerline, 10`, i3 fails to load properly the font when the pcf / bdf fonts are present. It succeeds, however, when the two `rm -rf` commands are uncommented. Any idea why?
