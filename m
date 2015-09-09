From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm: image thumbnails do not work
Date: Wed, 09 Sep 2015 13:35:41 +0000
Message-ID: <9679.c138910766@nixpkgs.nixlore.dev>
In-Reply-To: <9679@nixpkgs.nixlore.dev>
References: <9679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9679#issuecomment-138910766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, tumbler should be found via dbus normally. I don't know if it's possible to wrap an executable to find it. You can try. (I'm using xfce, so I have tumbler provided by default and not even clearing `$PATH` can avoid it.)
