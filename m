From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Mon, 25 Nov 2013 08:27:21 +0000
Message-ID: <1224.c29184210@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29184210
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

congratulations :)

I think we should blacklist nvidiafb by default.
As far as I know it doesn't work nicely with either nvidia or nouveau.
On my previous system (nvidia) I used the binary driver for X11 and the vesa framebuffer driver for the text consoles. Does anyone know of a reason to keep nvidiafb around?

It would be interesting to find out why this only happens on @roelof1967's system though.
