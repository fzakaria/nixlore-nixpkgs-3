From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Wed, 28 Feb 2018 11:06:56 +0000
Message-ID: <35347.rc171210777@nixpkgs.nixlore.dev>
In-Reply-To: <35347.r100022110@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev> <35347.r100022110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#discussion_r171210777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/chkcrontab/default.nix b/pkgs/tools/chkcrontab/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0gmxavjkjkvjysgf9cf5fcpk589gb75n1mn20iki82wifi1pk1jn";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A tool to detect crontab errors";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ma27 ];
> +    homepage = https://pypi.python.org/pypi/chkcrontab;

https://github.com/lyda/chkcrontab
