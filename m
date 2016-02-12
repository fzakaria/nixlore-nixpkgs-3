From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Fri, 12 Feb 2016 17:58:57 +0000
Message-ID: <12957.c183430858@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-183430858
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Still your argument on defense in depth really doesn't hold, because it does _not_ protect services that are already exempt from firewall rules. It _only_ protects you from rogue programs that are randomly binding to everything. Programs like this should _not_ run on your machine and if they're _really_ necessary you'd exempt them anyway... or even sandbox them properly.
