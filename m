From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 11:44:39 +0000
Message-ID: <61438.rc306272629@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304323232@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304323232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306272629
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -0,0 +1,27 @@
> +{stdenv, fetchgit, gettext, python, elfutils}:
> +
> +stdenv.mkDerivation {
> +  name = "libsystemtap";

Good to know! It is actually tagged as `release-3.2` in the git repo, I was just being lazy.
