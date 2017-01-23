From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 3.2.9 -> 3.4.1
Date: Mon, 23 Jan 2017 10:56:12 +0000
Message-ID: <22050.rc97293884@nixpkgs.nixlore.dev>
In-Reply-To: <22050.patch.a387a0f1717a@nixpkgs.nixlore.dev>
References: <22050@nixpkgs.nixlore.dev> <22050.patch.a387a0f1717a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22050#discussion_r97293884
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
> @@ -43,21 +43,15 @@ in stdenv.mkDerivation rec {
>    name = "mongodb-${version}";
>  
>    src = fetchurl {
> -    url = "http://downloads.mongodb.org/src/mongodb-src-r${version}.tar.gz";
> -    sha256 = "06q6j2bjy31pjwqws53wdpmn2x8w2hafzsnv1s3wx15pc9vq3y15";
> +    url = "https://fastdl.mongodb.org/src/mongodb-src-r${version}.tar.gz";

Domain changed to `fastdl` because that's what I found on the MongoDB website.
