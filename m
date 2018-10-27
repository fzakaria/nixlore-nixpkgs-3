From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Sat, 27 Oct 2018 16:40:13 +0000
Message-ID: <49264.rc228718761@nixpkgs.nixlore.dev>
In-Reply-To: <49264.patch.f7d9970df59d@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev> <49264.patch.f7d9970df59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#discussion_r228718761
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  checkPhase = ''
> +    ./test.bash
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Finds problems in C++ source that slow development of large code bases";
> +    homepage    = https://github.com/myint/cppclean;
> +    license     = "Apache-2.0";

`license = licenses.asl20;`
