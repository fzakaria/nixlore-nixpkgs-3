From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Fri, 24 Apr 2020 19:37:37 +0000
Message-ID: <85922.rc414816856@nixpkgs.nixlore.dev>
In-Reply-To: <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.patch.bdcbfc77c9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r414816856
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -48,23 +49,25 @@ mkDerivation rec {
> [...]
> +    boost17x
> +    lmdb
> +    spdlog
> +    cmark
> +    qtbase
> +    qtmultimedia
> +    qttools
> +    qtquickcontrols2

Have you tested this? I think you'll have to add qtgraphicaleffects to the inputs too
