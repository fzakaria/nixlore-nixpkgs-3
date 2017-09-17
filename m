From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fcitx-engines.rime: init at 0.3.2
Date: Sun, 17 Sep 2017 22:01:09 +0000
Message-ID: <29460.rc139322350@nixpkgs.nixlore.dev>
In-Reply-To: <29460.patch.d6b8ac6ca855@nixpkgs.nixlore.dev>
References: <29460@nixpkgs.nixlore.dev> <29460.patch.d6b8ac6ca855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29460#discussion_r139322350
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, cmake, boost, glog, leveldb, marisa, opencc,
> +  libyamlcpp, gmock }:
> +
> +stdenv.mkDerivation rec {
> +  name = "librime";

The `version` needs to be part of `name`.
