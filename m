From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.8 -> 0.1.9
Date: Sun, 04 Mar 2018 12:46:36 +0000
Message-ID: <36286.rc172047618@nixpkgs.nixlore.dev>
In-Reply-To: <36286.rc172045841@nixpkgs.nixlore.dev>
References: <36286@nixpkgs.nixlore.dev> <36286.rc172045841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36286#discussion_r172047618
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -11,7 +11,7 @@ python.pkgs.buildPythonApplication rec {
>      owner = "yandex";
>      repo = "gixy";
>      rev = "v${version}";
> -    sha256 = "0dg8j8pqlzdvmyfkphrizfqzggr64npb9mnm1dcwm6c3z6k2b0ii";
> +    sha256 = "11aps8a8xg1nlw36jgrmnaf38imfz2rj67wnlalrrsqb616xipcv";
>    };

@dotlambda I did neither know about that nor think of it when I packaged this :)
Let me take a look.
