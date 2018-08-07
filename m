From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: 3.0.4 -> 3.3.2
Date: Tue, 07 Aug 2018 09:55:49 +0000
Message-ID: <44593.rc208168748@nixpkgs.nixlore.dev>
In-Reply-To: <44593.rc208158283@nixpkgs.nixlore.dev>
References: <44593@nixpkgs.nixlore.dev> <44593.rc208158283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44593#discussion_r208168748
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "3.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "reason";
> -    rev = version;
> -    sha256 = "15qhx85him5rr4j0ygj3jh3qv9ijrn82ibr9scbn0qrnn43kj047";
> +    rev = "68a4124c772ee25c4729b005c8643851b1e17b92";

Yeah, looks like they just update the changelog to "release" stuff. 
Weird but if that's the way they want to do it, fine with me.
