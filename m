From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Sun, 10 Feb 2019 17:37:02 +0000
Message-ID: <55446.rc255347073@nixpkgs.nixlore.dev>
In-Reply-To: <55446@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#discussion_r255347073
X-GitHub-Login: steveej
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

What do you think of having two versions for this; one for v2 and v3?
