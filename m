From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsof-4.89: fixed for Darwin.
Date: Tue, 04 Oct 2016 21:53:34 +0000
Message-ID: <19222.rc81862429@nixpkgs.nixlore.dev>
In-Reply-To: <19222.rc81785158@nixpkgs.nixlore.dev>
References: <19222@nixpkgs.nixlore.dev> <19222.rc81785158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19222#discussion_r81862429
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -1,9 +1,12 @@
>  { stdenv, fetchurl }:
> -
> +let pkgs = import <nixpkgs> {};

Thanks, @adnelson. You're absolutely right. This is my first PR to nixpkgs. Please consider it a beginner's mistake :)
