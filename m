From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [19.09] firefox: 71.0 -> 72.0
Date: Wed, 08 Jan 2020 03:13:01 +0000
Message-ID: <77292.c571872369@nixpkgs.nixlore.dev>
In-Reply-To: <77292@nixpkgs.nixlore.dev>
References: <77292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77292#issuecomment-571872369
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am kinda unhappy about the use of `dontFixLibtool` here... I think it would be better to fixup the cargo hashsum check by putting back the unmodified file.
