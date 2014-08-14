From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Higan - new package (alpha stage!)
Date: Thu, 14 Aug 2014 22:26:32 +0000
Message-ID: <3506.c52253387@nixpkgs.nixlore.dev>
In-Reply-To: <3506@nixpkgs.nixlore.dev>
References: <3506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3506#issuecomment-52253387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep!
Here in my machine I wget it and run "nix-prefetch-url file:///tmp/higan_v....xz".

But the problems are a bit more serious. It compiles but the search path for BIOS files is hardcoded. Maybe I can study it and talk about within byuu's board (http://board.byuu.org/).
