From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Mon, 06 Apr 2020 19:52:48 +0000
Message-ID: <84466.rc404348213@nixpkgs.nixlore.dev>
In-Reply-To: <84466.patch.a95aaa617429@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev> <84466.patch.a95aaa617429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466#discussion_r404348213
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ cffi postgresql ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "PostgreSQL database adapter for the Python programming language";
> +    license = with licenses; [ lgpl3 ];
> +    homepage = http://github.com/chtd/psycopg2cffi/;

rfc 45
```suggestion
    homepage = "http://github.com/chtd/psycopg2cffi/";
```
