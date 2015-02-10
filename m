From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cdemu packages and module
Date: Tue, 10 Feb 2015 13:39:29 +0000
Message-ID: <6278.c73699980@nixpkgs.nixlore.dev>
In-Reply-To: <6278@nixpkgs.nixlore.dev>
References: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278#issuecomment-73699980
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-icon-theme has the setup-hook to fill XDG_ICON_DIRS. This is going to be moved in hicolor-icon-theme instead, ready in the gnome 3.14 branch. gdkpixbuf has the setup-hook for filling the pixbuf loader, so adding librsvg will add svg loaders.
