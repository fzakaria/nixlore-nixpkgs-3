From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Sat, 24 Aug 2019 08:26:56 +0000
Message-ID: <40082.rc317350199@nixpkgs.nixlore.dev>
In-Reply-To: <40082.rc313978569@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev> <40082.rc313978569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#discussion_r317350199
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -97,9 +105,10 @@ in stdenv.mkDerivation rec {
>    meta = {
>      description = "A scalable, high-performance, open source NoSQL database";
>      homepage = http://www.mongodb.org;
> -    license = licenses.agpl3;
> +    license = licenses.sspl;

In that case, I’d be inclined to either not offer patch versions after that date, or to at least continue to offer the last free version.
