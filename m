From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 19:31:29 +0000
Message-ID: <36842.rc174257160@nixpkgs.nixlore.dev>
In-Reply-To: <36842.rc174237349@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev> <36842.rc174237349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#discussion_r174257160
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/lib/default.nix b/tests/lib/default.nix
> @@ -0,0 +1,62 @@
> +{ pkgs }:
> +rec {

As I said, abstraction is currently done wrong, because there are not enough tests to generalise from. The comment-gathering re: what _kinds_ of tests can be done seems to happen somehow.

Consensus won't happen anyway, but right now even consistency will be a step ahead.

What I did miss is that I haven't added `[RFC]` and `[WIP]` tags in the name to clarify the intent; fixed that.
