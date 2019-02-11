From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Mon, 11 Feb 2019 10:27:38 +0000
Message-ID: <55446.rc255447508@nixpkgs.nixlore.dev>
In-Reply-To: <55446.rc255347073@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev> <55446.rc255347073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#discussion_r255447508
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/slirp4netns/default.nix b/pkgs/applications/virtualization/slirp4netns/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "slirp4netns-${version}";
> +  version = "0.3.0-alpha.2";

It would probably be easy to do, but I'd prefer to just merge this and upgrade to proper v3 whenever that's released.
