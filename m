From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] steam: use 32bit version of libva
Date: Mon, 20 Jan 2020 14:51:37 +0000
Message-ID: <73512.c576308226@nixpkgs.nixlore.dev>
In-Reply-To: <73512@nixpkgs.nixlore.dev>
References: <73512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73512#issuecomment-576308226
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a case where this seems to have broken a game. "DOTA Underlords" seems to expect a 64bit version of `libva.so` but now with this commit merged it fails to start. I guess if we just add the other lib it clashes? What are our options? Is there some way to have 32bit only LD_LIBRARY_PATH that contains those libs needed for 32bit systems?
