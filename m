From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-hexgl: init at unstable-2019-08-21
Date: Wed, 21 Aug 2019 23:54:11 +0000
Message-ID: <67222.rc316448346@nixpkgs.nixlore.dev>
In-Reply-To: <67222.patch.9ad99a811da8@nixpkgs.nixlore.dev>
References: <67222@nixpkgs.nixlore.dev> <67222.patch.9ad99a811da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67222#discussion_r316448346
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mutest/default.nix b/pkgs/development/libraries/mutest/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://ebassi.github.io/mutest/mutest.md.html;
> +    description = "A BDD testing framework for C, inspired by Mocha";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jtojnar ];

feel free to add me as a maintainer to this
