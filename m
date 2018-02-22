From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_10: init at 1.10 and set as default
Date: Thu, 22 Feb 2018 20:56:45 +0000
Message-ID: <35330.rc170090475@nixpkgs.nixlore.dev>
In-Reply-To: <35330.rc169938461@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev> <35330.rc169938461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330#discussion_r170090475
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.10.nix b/pkgs/development/compilers/go/1.10.nix
> @@ -179,7 +179,7 @@ stdenv.mkDerivation rec {
>      homepage = http://golang.org/;
>      description = "The Go Programming language";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ cstrahan orivej wkennington ];
> +    maintainers = with maintainers; [ cstrahan orivej velovix mic92 ];

@velovix he has his own fork of nixpkgs, he is working: https://triton.github.io/triton/
