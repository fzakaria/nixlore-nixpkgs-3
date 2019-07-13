From: "davlum" <davlum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-tools: init at 1.9.0
Date: Sat, 13 Jul 2019 19:19:08 +0000
Message-ID: <64681.rc303215907@nixpkgs.nixlore.dev>
In-Reply-To: <64681.rc303215065@nixpkgs.nixlore.dev>
References: <64681@nixpkgs.nixlore.dev> <64681.rc303215065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64681#discussion_r303215907
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/avro-tools/default.nix b/pkgs/development/tools/avro-tools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchurl {
> +    url =
> +    "https://repo1.maven.org/maven2/org/apache/avro/avro-tools/${version}/${name}.jar";
> +    sha256 = "164mcz7ljd2ikwsq9ba98galcjar4g4n6ag7kkh466nwrpbmd2zi";
> +  };
> +
> +  phases = "installPhase"; # so nix doesn't attempt to decompress

roger
