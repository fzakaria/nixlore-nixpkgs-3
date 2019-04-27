From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pazi: init at 0.2.0
Date: Sat, 27 Apr 2019 04:44:15 +0000
Message-ID: <60303.rc279143165@nixpkgs.nixlore.dev>
In-Reply-To: <60303.patch.b238684058a0@nixpkgs.nixlore.dev>
References: <60303@nixpkgs.nixlore.dev> <60303.patch.b238684058a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60303#discussion_r279143165
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pazi/default.nix b/pkgs/tools/misc/pazi/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform}:

Another nitpick, sorry :P There's a space after the opening brace but none before the closing brace.
