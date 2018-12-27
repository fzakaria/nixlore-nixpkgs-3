From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Thu, 27 Dec 2018 02:12:16 +0000
Message-ID: <43150.c450056204@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056204
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This documentation was helpful in getting icons to actually work in a [GTK app](https://github.com/cdepillabout/termonad/pull/91) I am developing.

It would be really nice to get this in the nixpkgs manual.

The one problem I did run into was with `hicolor-icon-theme`, as mentioned above.  The documentation makes it sound like all you need to do is add this as a `buildInput` and icons should be visible.  However, it doesn't look like the `hicolor-icon-theme` derivation actually contains any icons.  Instead I had to use `gnome3.adwaita-icon-theme`.

Other than that, this looks good and is a :+1: from me.
