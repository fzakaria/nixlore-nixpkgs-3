From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Sun, 09 Sep 2018 07:31:59 +0000
Message-ID: <46210.c419696717@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419696717
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started restructuring the `buildRustCrate` after some feedback from @Mic92. There are also a bunch of rudimentary tests now for all the edge cases of cargo that I encountered so far.
