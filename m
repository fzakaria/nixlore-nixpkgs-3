From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't open links in Firefox
Date: Sun, 25 Apr 2021 17:19:04 +0000
Message-ID: <78961.c826358103@nixpkgs.nixlore.dev>
In-Reply-To: <78961@nixpkgs.nixlore.dev>
References: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961#issuecomment-826358103
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still affecting 20.09; `(discord.override { nss = nss_latest; })` is necessary to get working links.
