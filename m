From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Thu, 14 Feb 2019 20:53:37 +0000
Message-ID: <55658.rc257007480@nixpkgs.nixlore.dev>
In-Reply-To: <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r257007480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx-effects/default.nix b/pkgs/development/python-modules/aiolifx-effects/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ aiolifx ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/amelchio/aiolifx_effects;
> +    license = licenses.mit;
> +    description = "aiolifx light effects";

Please be more descriptive and follow https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes.
