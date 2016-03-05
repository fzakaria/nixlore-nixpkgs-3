From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding services.nginx.http.server.<name> option
Date: Sat, 05 Mar 2016 17:08:42 +0000
Message-ID: <5956.c192688297@nixpkgs.nixlore.dev>
In-Reply-To: <5956@nixpkgs.nixlore.dev>
References: <5956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5956#issuecomment-192688297
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: for now, I want to review this carefully, but haven't got the time at this moment.

(We have started building something similar, but is not in a mergeable state, yet, as some things are very opinionated and I'd like to merge the efforts) 

Those interested, may want to look at the following, feel free to cherry-pick valuable commits into the branch or improve on our ideas :)
https://github.com/mayflower/nixpkgs/commit/1031c3af6af0d0a95cddee7d54b3f972d8e5bb29
https://github.com/mayflower/nixpkgs/commit/d587e789fc12e4ad2de8183c676f59c960732e0a
https://github.com/mayflower/nixpkgs/commit/d9bd2da67fb5c50d7e7f4214f5ebeef937faef67
https://github.com/mayflower/nixpkgs/commit/f89d5e4774e493c2e88dfe91213cb9241fb36444
https://github.com/mayflower/nixpkgs/commit/d7681dbba838667c280a61dcd1fe84eb1b621b00
https://github.com/mayflower/nixpkgs/commit/4de5cdfa2ed82e294c94a217a73179c4c6c4f714
https://github.com/mayflower/nixpkgs/commit/a88b7379c5457f19f450902c44c39dc24dd2de3a
https://github.com/mayflower/nixpkgs/commit/c50e243831854b3c08a80e827b8c9dd82844aea8
https://github.com/mayflower/nixpkgs/commit/0b7b77a925f3ffb95fd78d0c615d1b5c838e1202
https://github.com/mayflower/nixpkgs/commit/e3bcf876c7d39d4d8b45f6b0cc5bc050407db564
https://github.com/mayflower/nixpkgs/commit/bd77646a64df6c295ee43050a7a975d3def9bc0a
https://github.com/mayflower/nixpkgs/commit/3ce06d5877ff7f863dea552f5a03340c87abd8c9

Usage in:
https://github.com/mayflower/mf-nixops/blob/master/nodes/raumselektor.nix
https://github.com/mayflower/mf-nixops/blob/master/component/hydra.nix#L41-L50

/cc @fadenb @fpletz
