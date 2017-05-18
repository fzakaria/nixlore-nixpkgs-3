From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 18 May 2017 15:32:08 +0000
Message-ID: <25023.c302441432@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-302441432
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar,

I just tested the patch from #25892, which correctly creates the `/etc/X11/Xresources` file with `Xft.dpi` set, *but* it is *completely ignored by **Firefox***.
