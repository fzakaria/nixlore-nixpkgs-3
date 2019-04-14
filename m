From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Sun, 14 Apr 2019 19:45:15 +0000
Message-ID: <55279.rc275171132@nixpkgs.nixlore.dev>
In-Reply-To: <55279.rc254069508@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.rc254069508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r275171132
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    url = "http://www.corpit.ru/mjt/tinycdb/${name}.tar.gz";
> +    sha256 = "0g6n1rr3lvyqc85g6z44lw9ih58f2k1i3v18yxlqvnla5m1qyrsh";
> +  };
> +
> +  meta = with lib; {
> +
> +    description = "utility to manipulate constant databases (cdb)";
> +    outputsToInstall = outputs;

I think @symphorien is asking why you are installing the dev output by default? He linked to a wiki page which says not to do that.
