From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telega-server: init at 0.4.0
Date: Wed, 17 Jul 2019 09:32:08 +0000
Message-ID: <64977.rc304306727@nixpkgs.nixlore.dev>
In-Reply-To: <64977.rc304291528@nixpkgs.nixlore.dev>
References: <64977@nixpkgs.nixlore.dev> <64977.rc304291528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64977#discussion_r304306727
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telega-server/default.nix
> @@ -0,0 +1,31 @@
> +{ fetchFromGitHub, stdenv, tdlib }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2019-07-10";

The latest release `v0.2.5` is far behind (like 250 commits) the `master` branch. I'm still pretty new to Nix so I don't know if it's ok to use such versions.
