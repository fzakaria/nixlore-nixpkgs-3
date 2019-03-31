From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Sun, 31 Mar 2019 21:35:11 +0000
Message-ID: <58602.rc270685928@nixpkgs.nixlore.dev>
In-Reply-To: <58602.patch.effc0c8860a3@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev> <58602.patch.effc0c8860a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#discussion_r270685928
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      done
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      homepage = http://openjdk.java.net/;
> +      license = licenses.gpl2;
> +      description = "The open-source Java Development Kit";
> +      maintainers = with maintainers; [ edwtjo ];

@edwtjo Are you still maintaining the Java packages?
