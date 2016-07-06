From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox broken due to hardcoded /usr/share/X11
Date: Wed, 06 Jul 2016 14:59:04 +0000
Message-ID: <16744.c230799116@nixpkgs.nixlore.dev>
In-Reply-To: <16744@nixpkgs.nixlore.dev>
References: <16744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16744#issuecomment-230799116
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting! It looks like we'll have to replace the bundled Qt with our own build. Not a big deal, we've done that before. I'll have this fixed as soon as I figure out what Qt version Dropbox is using.
