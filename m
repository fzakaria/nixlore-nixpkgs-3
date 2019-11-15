From: "thefenriswolf" <thefenriswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tensorman: init at 0.1.0
Date: Fri, 15 Nov 2019 11:29:17 +0000
Message-ID: <73452.rc346780700@nixpkgs.nixlore.dev>
In-Reply-To: <73452.rc346779668@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev> <73452.rc346779668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452#discussion_r346780700
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,26 @@
> [...]
> + 
> +cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";
> +
> +  meta = with stdenv.lib; {
> +    description = "Utility for easy management of Tensorflow containers";
> +    homepage = https://github.com/pop-os/tensorman/;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms =  [ "x86_64-linux" ];

it depends on docker and the developers state that it is written for [Linux](https://github.com/pop-os/tensorman) also I have no way of testing this on darwin
