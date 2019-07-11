From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilt: 0.8.8 -> 0.9.4
Date: Thu, 11 Jul 2019 07:50:27 +0000
Message-ID: <64581.rc302406321@nixpkgs.nixlore.dev>
In-Reply-To: <64581.patch.8d8ed8e6f610@nixpkgs.nixlore.dev>
References: <64581@nixpkgs.nixlore.dev> <64581.patch.8d8ed8e6f610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64581#discussion_r302406321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
> @@ -1,29 +1,27 @@
> [...]
> -  buildFlagsArray = ("-ldflags=-X main.version=${version} -X main.date=2019-06-03");
> +  buildFlagsArray = ("-ldflags=-X main.version=${version} -X main.date=2019-07-10");
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "Local development tool to manage your developer instance when your team deploys to Kubernetes in production";
> -    homepage = https://tilt.dev/;
> +    homepage = "https://tilt.dev/";

Why?
