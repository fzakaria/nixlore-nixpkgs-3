From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 16:24:40 +0000
Message-ID: <42631.c400740179@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400740179
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of digging it seems like the `moz.build` in the `widget/gtk` directory is missing a `CXXFLAGS += CONFIG['GLIB_CFLAGS']` line. I am testing that locally right now.
