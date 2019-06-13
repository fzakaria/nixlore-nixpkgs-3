From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 19:09:27 +0000
Message-ID: <63097.rc293535026@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.d9b030c25d74@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.d9b030c25d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r293535026
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
>      sha256 = "1hl9s69a5ql5nckc0ifh2fzlgsgv1wsn6yhqkpnrhasqkhj0hgv4";
>    };
>  
> -  outputs = [ "out" "dev" ];

What is the reason for no longer splitting the derivation?
