From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 01 Apr 2018 14:36:51 +0000
Message-ID: <35065.c377791121@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-377791121
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the esp path can be set by a config file as well, so that might be a fix for the time till the upstream issue is fixed.

See i.e. https://wiki.archlinux.org/index.php/Fwupd#Running_fwupd

Edit: It is available in fwupd 1.0.6
