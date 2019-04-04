From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove nodejs-6_x which is about to enter EOL
Date: Thu, 04 Apr 2019 18:27:39 +0000
Message-ID: <58976.c480011393@nixpkgs.nixlore.dev>
In-Reply-To: <58976@nixpkgs.nixlore.dev>
References: <58976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58976#issuecomment-480011393
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan @adisbladis Quite some time ago (according to my stash it was in the end of october) I abandoned the node2nix approach and repackaged it successfully using yarn2nix (and nodejs 8) because I also think that right now it's way too hacky.
Unfortunately I currently have two impediments regarding the upstreaming of it, for one I depend on (the not yet merged) git support for yarn2nix introduced in (edit: ~https://github.com/moretea/yarn2nix/pull/85~ https://github.com/moretea/yarn2nix/pull/92) and I am also a little short of time for at least the next two weeks.
