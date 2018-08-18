From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells: Avoid overriding the environment for other child shells
Date: Sat, 18 Aug 2018 15:22:25 +0000
Message-ID: <44720.c414065493@nixpkgs.nixlore.dev>
In-Reply-To: <44720@nixpkgs.nixlore.dev>
References: <44720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44720#issuecomment-414065493
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would call it `/etc/set-environment`, mainly for continuity with the old name, and since it's a script.

Good point.

> Well, but having those files depend on each other and not on `/etc` has its merits.

Yeah, I'm fine with both. I guess referencing it from nix code means there's some checks at evaluation time at least.
