From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Thu, 14 Nov 2019 21:01:13 +0000
Message-ID: <60182.rc346543622@nixpkgs.nixlore.dev>
In-Reply-To: <60182.rc346543347@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.rc346543347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r346543622
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip-search/default.nix b/pkgs/tools/text/grip-search/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, boost, pkgconfig, cmake }:

Sorry that I didn't mention this also.
