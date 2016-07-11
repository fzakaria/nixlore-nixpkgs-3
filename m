From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to lock screen in xfce
Date: Mon, 11 Jul 2016 10:12:15 +0000
Message-ID: <16845.c231694970@nixpkgs.nixlore.dev>
In-Reply-To: <16845@nixpkgs.nixlore.dev>
References: <16845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16845#issuecomment-231694970
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's because there is no blessed lock screen for XFCE. `xflock4` tries XScreenSaver, GNOME Screensaver, XLock and SLock -- in that order.
