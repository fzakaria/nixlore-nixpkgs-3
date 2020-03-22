From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 22 Mar 2020 01:50:58 +0000
Message-ID: <81626.c602134915@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602134915
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, epiphany webprocess crashes on a bunch of pages consistently (eg. duckduckgo), but it's «at least» not a regression, happens in 3.34 too. I'm not sure when it started to happen, perhaps on the glvnd changes? (I could've sworn the issue was fixed when I ran an earlier 3.36 beta, but might've imagined it).
