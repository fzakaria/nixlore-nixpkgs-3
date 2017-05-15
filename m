From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Mon, 15 May 2017 17:00:38 +0000
Message-ID: <25791.c301537279@nixpkgs.nixlore.dev>
In-Reply-To: <25791@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#issuecomment-301537279
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I moved recipes to satisfy the 'package/default.nix' format, as well as replaced `with rec {....}` with `let ... in`. 

OS X Travis seems to time out, could you please tell me how I can decrease the build time? My first idea was to set `doCheck = false;` in some recipes exclusively for OS X, is there a way to do it?
