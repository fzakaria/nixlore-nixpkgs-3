From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Sun, 28 Oct 2018 10:54:07 +0000
Message-ID: <49264.rc228743598@nixpkgs.nixlore.dev>
In-Reply-To: <49264.rc228718761@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev> <49264.rc228718761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#discussion_r228743598
X-GitHub-Login: nthorne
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

There it was; thanks, @c0bw3b!
