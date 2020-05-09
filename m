From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashcards v0.1.2
Date: Sat, 09 May 2020 18:20:51 +0000
Message-ID: <87408.rc422528759@nixpkgs.nixlore.dev>
In-Reply-To: <87408.patch.cc2e800a722e@nixpkgs.nixlore.dev>
References: <87408@nixpkgs.nixlore.dev> <87408.patch.cc2e800a722e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87408#discussion_r422528759
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bashcards/default.nix b/pkgs/tools/misc/bashcards/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchFromGitHub
> +, stdenv

Swap these two (put `stdenv` on the first line).
