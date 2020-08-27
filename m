From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Thu, 27 Aug 2020 15:25:25 +0000
Message-ID: <83321.rc478504013@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc470960975@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc470960975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r478504013
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh b/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh
> @@ -0,0 +1,20 @@
> +# Hook that propagates wrapper arguments up to the
> +# python interpreter buildEnv environment.
> +echo "Sourcing propagate-wrapper-args.sh"
> +
> +propagateWrapperArgsHook() {

That sounds like a good idea to me! I don't think it's a blocker for this pull request, right?
