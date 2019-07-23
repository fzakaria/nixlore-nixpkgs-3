From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 10:49:03 +0000
Message-ID: <61438.rc306252460@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304323232@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304323232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306252460
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -0,0 +1,27 @@
> +{stdenv, fetchgit, gettext, python, elfutils}:
> +
> +stdenv.mkDerivation {
> +  name = "libsystemtap";

**If** there is no stable release the convention is to set the version to `unstable-YYYY-MM-DD` where the date is the date of the commit you're referencing.
