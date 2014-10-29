From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make QSettings use /run/current-system/sw/etc/xdg instead of /etc/xdg for global settings
Date: Wed, 29 Oct 2014 04:17:46 +0000
Message-ID: <4526.c60871957@nixpkgs.nixlore.dev>
In-Reply-To: <4526@nixpkgs.nixlore.dev>
References: <4526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4526#issuecomment-60871957
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also thought to do that originally, but it surprisingly didn't look so simple in the 4.8 code base.  I looked at the 5.3 codebase now, and there it seems more straight-forward.  I'll look into it more.
