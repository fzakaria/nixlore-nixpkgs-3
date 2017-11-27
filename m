From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drake-factual: init at 1.0.3
Date: Mon, 27 Nov 2017 20:36:39 +0000
Message-ID: <32121.rc153315407@nixpkgs.nixlore.dev>
In-Reply-To: <32121.patch.ae30f28fc57e@nixpkgs.nixlore.dev>
References: <32121@nixpkgs.nixlore.dev> <32121.patch.ae30f28fc57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32121#discussion_r153315407
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/drake-factual/default.nix b/pkgs/development/tools/build-managers/drake-factual/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  phases = [ "unpackPhase" "patchPhase" "configurePhase" "buildPhase" "checkPhase"];
> +
> +  meta = with stdenv; {
> +    description = "a simple-to-use, extensible, text-based data workflow tool that organizes command execution around data and its dependencies";
> +    homepage = https://github.com/Factual/drake;
> +    license = licenses.epl;
> +    platforms = lib.platforms.linux;
> +    maintainers = with maintainers; [ rybern ];

`lib.maintainers`
