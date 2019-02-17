From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Games don't work on sway-beta
Date: Sun, 17 Feb 2019 12:04:20 +0000
Message-ID: <55932.c464448491@nixpkgs.nixlore.dev>
In-Reply-To: <55932@nixpkgs.nixlore.dev>
References: <55932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55932#issuecomment-464448491
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, strange, it works on my system with both `nix-shell` and `nix run` and I've also tested it on 36f316007494c388df1fec434c1e658542e3c3cc.

I guess it either depends on other NixOS configuration settings, environment variables or the hardware.
Have you tried running `strace etr`? Maybe that outputs something useful.
