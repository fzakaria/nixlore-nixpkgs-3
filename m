From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Mon, 10 Sep 2018 21:09:54 +0000
Message-ID: <46210.c420062098@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-420062098
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started playing with this a bit more and it seems that there is still a lot of headroom to improve in regards to what carnix produces and what we are able to properly build.. The `brotli` crate is a great example...
