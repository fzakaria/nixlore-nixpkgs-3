From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 19:17:41 +0000
Message-ID: <45935.c417953556@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417953556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to check if the profile you installed the packages to is listed in `$XDG_DATA_DIRS` environment variable and if the icons are in the profile. Not sure what else could that be.
