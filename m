From: "OCmylife" <OCmylife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse and keyboard doesn't work with X.Org after update
Date: Wed, 29 Mar 2017 07:19:41 +0000
Message-ID: <24348.c290004916@nixpkgs.nixlore.dev>
In-Reply-To: <24348@nixpkgs.nixlore.dev>
References: <24348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24348#issuecomment-290004916
X-GitHub-Login: OCmylife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a workaround to set the Keyboard-Layout directly with ibus: ibus list-engine && ibus engine xkb.xx.yy.zz
Ibus-setup doesn't work with Gnome, but there's already two bug reports open since last year. But unfortunately my workaround doesn't stick after a reboot. Maybe a script could help, that runs this command, after the boot process has finished
