From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 19 Oct 2019 21:31:59 +0000
Message-ID: <60788.c544199010@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-544199010
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos/tests/mastodon/webserver.nix` uses postgresql with a socket. I'm yet not convinced the configuration in that test is correct, but it gets the web server running. I've resorted to searching the Mastodon source code to figure out what its configuration variables do.

Actually the postgres socket thing works exactly like you did it in the test :sparkles:
