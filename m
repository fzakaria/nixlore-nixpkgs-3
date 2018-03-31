From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 4.0.3 -> 4.1
Date: Sat, 31 Mar 2018 06:09:53 +0000
Message-ID: <38172.rc178424333@nixpkgs.nixlore.dev>
In-Reply-To: <38172.patch.25b81a053eaf@nixpkgs.nixlore.dev>
References: <38172@nixpkgs.nixlore.dev> <38172.patch.25b81a053eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38172#discussion_r178424333
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -55,48 +55,48 @@ let
> [...]
>      compilerrt = fetch {
>        repo = "swift-compiler-rt";
> -      sha256 = "1hj4qaj4c9n2wzg2cvarbyl0n708zd1dlw4zkzq07fjxxqs36nfa";
> +      sha256 = "1wkymmxi2v759xkwlzfrq9rivndjfvp6ikrzz10mvvrvyvrgwqnl";
>      };
>      cmark = fetch {
>        repo = "swift-cmark";
>        sha256 = "1nmxp0fj749sgar682c5nsj7zxxigqwg973baxj2r656a7ybh325";

I checked this multiple times, but it still bugs me that the hash for this didn't change! haha
