From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openscenegraph: drop 3.4.x
Date: Tue, 06 Aug 2019 21:18:00 +0000
Message-ID: <66227.c518847677@nixpkgs.nixlore.dev>
In-Reply-To: <66227@nixpkgs.nixlore.dev>
References: <66227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66227#issuecomment-518847677
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c minimal testing but I was able to load up both `flightgear` and `speed-dreams` and poke around. Doing a quick grep (`~/nixpkgs> grep -inR openscenegraph_3_4 pkgs/`) yielded no results, so I think this PR catches all the remaining programs which require it.
