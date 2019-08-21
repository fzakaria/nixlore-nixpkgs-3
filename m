From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Wed, 21 Aug 2019 23:56:52 +0000
Message-ID: <67222.rc316448901@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.144ac2bd16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316448901
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gthree/default.nix b/pkgs/development/libraries/gthree/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    owner = "alexlarsson";
> +    repo = "gthree";
> +    rev = "dac46b0f35e29319c004c7e17b5f345ef4c04cb8";
> +    sha256 = "16ixis2g04000zffm44s7ir64vn3byz9a793g2s76aasqybl86i2";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

Comment describing patch perhaps?
