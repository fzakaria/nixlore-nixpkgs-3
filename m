From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo kate configuration.nix &` not asking for sudo permissions
Date: Sat, 23 Feb 2019 11:57:01 +0000
Message-ID: <56230.c466642284@nixpkgs.nixlore.dev>
In-Reply-To: <56230@nixpkgs.nixlore.dev>
References: <56230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56230#issuecomment-466642284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this is NixOS issue, I can reproduce it on Ubuntu. Either way, you should not try to run graphical applications with `sudo`: https://wiki.archlinux.org/index.php/Running_GUI_applications_as_root
