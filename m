From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_12: init at go 1.12
Date: Tue, 05 Mar 2019 10:18:31 +0000
Message-ID: <56500.rc262431592@nixpkgs.nixlore.dev>
In-Reply-To: <56500.rc262157722@nixpkgs.nixlore.dev>
References: <56500@nixpkgs.nixlore.dev> <56500.rc262157722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56500#discussion_r262431592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
> @@ -0,0 +1,244 @@
> [...]
> +  '';
> +
> +  setupHook = ./setup-hook.sh;
> +
> +  disallowedReferences = [ goBootstrap ];
> +
> +  meta = with stdenv.lib; {
> +    branch = "1.11";

Not too bad though. I am not aware of any usage of this attribute.
