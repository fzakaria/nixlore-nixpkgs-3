From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] firefox, firefox-bin: 72.0.2 -> 73.0 [WIP]
Date: Mon, 17 Feb 2020 20:37:45 +0000
Message-ID: <80119.c587149914@nixpkgs.nixlore.dev>
In-Reply-To: <80119@nixpkgs.nixlore.dev>
References: <80119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80119#issuecomment-587149914
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been avoiding to do the global NSS (sqlite, nspr, …) bumps on stable branches. I am not sure we want to start with this so late in the release cycle.
