From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Wed, 14 Aug 2019 16:52:18 +0000
Message-ID: <40082.rc313978569@nixpkgs.nixlore.dev>
In-Reply-To: <40082.patch.80e6da7bd399@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev> <40082.patch.80e6da7bd399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#discussion_r313978569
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

Won’t this mean that AGPL versions of MongoDB are marked as non-free?
