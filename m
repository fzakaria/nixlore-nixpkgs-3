From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Robomongo keyword so users can find it by searching 'robomongo'
Date: Tue, 14 Jan 2020 20:50:08 +0000
Message-ID: <77688.rc366565353@nixpkgs.nixlore.dev>
In-Reply-To: <77688.patch.7b28d12b14ae@nixpkgs.nixlore.dev>
References: <77688@nixpkgs.nixlore.dev> <77688.patch.7b28d12b14ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77688#discussion_r366565353
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
> @@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      homepage = https://robomongo.org/;
> -    description = "Query GUI for mongodb";
> +    description = "Robomongo, Query GUI for mongodb";


`description = "Query GUI for mongodb. Formerly called Robomongo.";`
