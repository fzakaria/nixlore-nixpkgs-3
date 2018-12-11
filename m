From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.6.1 -> 3.6.2
Date: Tue, 11 Dec 2018 08:32:34 +0000
Message-ID: <51814.rc240511538@nixpkgs.nixlore.dev>
In-Reply-To: <51814.patch.796d270f531d@nixpkgs.nixlore.dev>
References: <51814@nixpkgs.nixlore.dev> <51814.patch.796d270f531d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51814#discussion_r240511538
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/platformio/core.nix b/pkgs/development/arduino/platformio/core.nix
> @@ -79,5 +79,6 @@ in buildPythonApplication rec {
>      homepage = http://platformio.org;
>      license = licenses.asl20;
>      maintainers = with maintainers; [ mog makefu ];
> +    broken = stdenv.isAarch64;

Oh, this was already defined above and I missed it. Sorry.
