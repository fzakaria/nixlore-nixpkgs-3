From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Thu, 22 Aug 2019 00:43:06 +0000
Message-ID: <67222.rc316457374@nixpkgs.nixlore.dev>
In-Reply-To: <67222.rc316448251@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.rc316448251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316457374
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mutest/default.nix b/pkgs/development/libraries/mutest/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "mutest";
> +  version = "unstable-2019-10-12";
> +
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "ebassi";
> +    repo = "mutest";

Probably should have thought of that when I wrote the pantheon expressions. Would have saved me #66136 :rofl:
