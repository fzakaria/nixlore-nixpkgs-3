From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 16:12:02 +0000
Message-ID: <45630.rc212831155@nixpkgs.nixlore.dev>
In-Reply-To: <45630.rc212830986@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev> <45630.rc212830986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#discussion_r212831155
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goa/default.nix b/pkgs/development/tools/goa/default.nix
> @@ -21,5 +21,6 @@ buildGoPackage rec {
>      description = "A framework for building microservices in Go using a unique design-first approach";
>      license = licenses.mit;
>      maintainers = [ maintainers.rushmorem ];
> +    broken = true;

Goa seemed to build right now, is go110 just required here? https://hydra.nixos.org/build/80201530
