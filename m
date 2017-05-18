From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Not respecting 'services.xserver.dpi' after moving to GTK3
Date: Thu, 18 May 2017 14:46:56 +0000
Message-ID: <25023.c302426439@nixpkgs.nixlore.dev>
In-Reply-To: <25023@nixpkgs.nixlore.dev>
References: <25023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25023#issuecomment-302426439
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that `fonts.fontconfig.dpi` fixes this correctly?

I don't think it so. Here, setting it has no effect in *Firefox* or *Gnumeric*. I imagined it was already set indirectly by `services.xserver.dpi`.

The only thing that fixes the problem for me, @abbradar, is adding a `.Xresources` to my home folder.
