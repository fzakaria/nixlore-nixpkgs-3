From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 1.1.0 -> 1.1.1
Date: Tue, 27 Sep 2016 14:32:46 +0000
Message-ID: <18997.rc80706209@nixpkgs.nixlore.dev>
In-Reply-To: <18997.patch.badd0ce218b6@nixpkgs.nixlore.dev>
References: <18997@nixpkgs.nixlore.dev> <18997.patch.badd0ce218b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18997#discussion_r80706209
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go2nix/default.nix b/pkgs/development/tools/go2nix/default.nix
> @@ -27,4 +27,10 @@ buildGoPackage rec {
>    '';
>  
>    allowGoReference = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Go apps packaging for Nix";
> +    homepage = https://github.com/kamilchm/go2nix;
> +    maintainers = with maintainers; [ kamilchm ];

Great. Under which license do you release your code?
