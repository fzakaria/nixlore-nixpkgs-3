From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.0.0 -> 1.0.5
Date: Sat, 06 Jun 2020 14:46:44 +0000
Message-ID: <88681.c640072363@nixpkgs.nixlore.dev>
In-Reply-To: <88681@nixpkgs.nixlore.dev>
References: <88681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88681#issuecomment-640072363
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to abandon the tests for now. Once there's more logging in the upstream tests I'll give it another crack.

Also added an upgrade script that does most tasks in parallel.
I know it's pretty uncommon but I'll be the one to maintain it, if I stop maintaining this I'll convert it to bash first (similar to `nym/update.sh`)
