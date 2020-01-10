From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Fri, 10 Jan 2020 17:31:28 +0000
Message-ID: <77452.rc365347423@nixpkgs.nixlore.dev>
In-Reply-To: <77452.rc365346928@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev> <77452.rc365346928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#discussion_r365347423
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -532,4 +532,9 @@ mapAliases ({
>  
>    # added 2019-10-28
>    gnatsd = nats-server;
> +
> +  # added 2020-01-10
> +  tor-browser-bundle = throw "use tor-browser-bundle-bin instead.";
> +  # added 2020-01-10
> +  tor-browser-unwrapped = throw "use tor-browser-bundle-bin instead.";

I want to avoid automatically doing "the right thing here", but having people explicitly making the decision. I will update the message however.
