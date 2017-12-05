From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uwimap pollution of `include/`
Date: Tue, 05 Dec 2017 00:21:39 +0000
Message-ID: <32302.c349152752@nixpkgs.nixlore.dev>
In-Reply-To: <32302@nixpkgs.nixlore.dev>
References: <32302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32302#issuecomment-349152752
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated `uwsgi` which had a `preBuild` hack that also touched a `unix.h` file for the PHP plugin... :wine_glass:
