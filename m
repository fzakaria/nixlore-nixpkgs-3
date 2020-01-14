From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Robomongo keyword so users can find it by searching 'robomongo'
Date: Tue, 14 Jan 2020 21:23:18 +0000
Message-ID: <77688.rc366579087@nixpkgs.nixlore.dev>
In-Reply-To: <77688.patch.7b28d12b14ae@nixpkgs.nixlore.dev>
References: <77688@nixpkgs.nixlore.dev> <77688.patch.7b28d12b14ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77688#discussion_r366579087
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>      name = "robo3t";
>      exec = "robo3t";
>      icon = icon;
> -    comment = "Query GUI for mongodb";
> +    comment = "Query GUI for mongodb. Formerly called Robomongo.";

I don't think its necessary to repeat the alias here, it's only useful in `meta.description` for `nix search`.
