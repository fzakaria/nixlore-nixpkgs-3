From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-client: 0.1.16 -> 0.2.4
Date: Sat, 02 Nov 2019 13:37:15 +0000
Message-ID: <71853.rc341811466@nixpkgs.nixlore.dev>
In-Reply-To: <71853.patch.e276c24db51b@nixpkgs.nixlore.dev>
References: <71853@nixpkgs.nixlore.dev> <71853.patch.e276c24db51b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71853#discussion_r341811466
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -1,8 +1,11 @@
>  { stdenv
> +, fetchFromGitHub
> +, autoconf
> +, automake

replace both with just `autoreconfHook`
