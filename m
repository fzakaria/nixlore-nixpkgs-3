From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed fonts are not visible to xfontsel
Date: Tue, 03 May 2016 13:15:32 +0000
Message-ID: <15189.c216523523@nixpkgs.nixlore.dev>
In-Reply-To: <15189@nixpkgs.nixlore.dev>
References: <15189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15189#issuecomment-216523523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, `xfontsel` and `xlsfonts` don't show client side fonts. These commands (like all X11 server-side font support) are obsolete and probably shouldn't be used.
