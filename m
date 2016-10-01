From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 05:25:33 +0000
Message-ID: <19117.rc81444308@nixpkgs.nixlore.dev>
In-Reply-To: <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r81444308
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -0,0 +1,30 @@
> +  { stdenv, fetchFromGitHub, lib }:

I see you're using both `stdenv.lib` and `lib`, perhaps stick to the former for consistency (they should be the same thing).
