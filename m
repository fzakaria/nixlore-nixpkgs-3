From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 12:47:36 +0000
Message-ID: <19073.rc81127480@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81127480
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "080bd1f";
> +    md5 = "3928c2cea051f3a505e21c396c57d054";
> +    } ;
> +    JAVA_HOME = "${jdk}";
> +    shellHook = ''
> +
> +    export PS1="BGE > " '';
> +#    LD_LIBRARY_PATH="${stdenv.cc.cc}/lib64";

Please remove commented cruft
