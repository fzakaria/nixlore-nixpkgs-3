From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 27 Feb 2020 19:58:25 +0000
Message-ID: <80402.c592149185@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-592149185
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably best to not have this package at all, if that fix isn't included, since any other emoji font will result in painful rendering (and as I mentioned before, the developer does not see reason to fix that). If you think that keeps it from merging I'm happy to close

It seems that text only/black emoji was causing the issues " Text-only emoji turns the whole line blank under Arch". In NixOS we default use color emoji.
