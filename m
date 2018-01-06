From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Sat, 06 Jan 2018 15:44:33 +0000
Message-ID: <33460.rc160028206@nixpkgs.nixlore.dev>
In-Reply-To: <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r160028206
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, stdenv, lib, fetchurl, makeWrapper, jre }:

The `pkgs` parameter looks unused.  Note also that `lib` can be (and is typically) accessed via `stdenv.lib`.
