From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-app-engine-go-sdk: init at 1.9.53
Date: Sat, 20 May 2017 17:42:13 +0000
Message-ID: <25856.rc117614205@nixpkgs.nixlore.dev>
In-Reply-To: <25856.rc117606665@nixpkgs.nixlore.dev>
References: <25856@nixpkgs.nixlore.dev> <25856.rc117606665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856#discussion_r117614205
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Google App Engine SDK for Go";
> +    version = version;
> +    homepage = "https://cloud.google.com/appengine/docs/go/";
> +    license = licenses.asl20;
> +    platforms = with platforms; linux ++ darwin;

I'm so happy to maintain this package.
I will push new commits that add myself to maintainer list.
