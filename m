From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java segfaults when running JOSM
Date: Mon, 23 May 2016 18:28:20 +0000
Message-ID: <15117.c221054752@nixpkgs.nixlore.dev>
In-Reply-To: <15117@nixpkgs.nixlore.dev>
References: <15117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15117#issuecomment-221054752
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no particular opinion on that. I'm using the pre-version-bump revision of nixpkgs as the base for my own (custom) mcupdater derivation, so I'm good either way.

Though it occurs to me that this is probably some sort of bug in freetype, or at least it'd be good to see a backtrace from a debug build. (Is there a standard way I can use to get a debug-built freetype?)
