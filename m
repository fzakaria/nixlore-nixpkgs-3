From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Fri, 24 Apr 2020 20:43:01 +0000
Message-ID: <85922.rc414851328@nixpkgs.nixlore.dev>
In-Reply-To: <85922.rc414816856@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.rc414816856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r414851328
X-GitHub-Login: doronbehar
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

I did manage to make it launch and login but I had nothing showing up in conversations and I assumed it's an upstream bug. Now with `qtgraphicaleffects` it's added to the environment of the wrapper and the conversations show themselves so :+1:. Thanks.
