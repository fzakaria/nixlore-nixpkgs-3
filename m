From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Tue, 05 Feb 2019 22:19:29 +0000
Message-ID: <55279.rc254069956@nixpkgs.nixlore.dev>
In-Reply-To: <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r254069956
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    longDescription = ''
> +      tinycdb is a small, fast and reliable utility and subroutine
> +      library for creating and reading constant databases. The database
> +      structure is tuned for fast reading.
> +      '';
> +
> +    homepage = http://corpit.ru/mjt/tinycdb.html;
> +    license = licenses.gpl3Plus;

http://www.corpit.ru/mjt/tinycdb/copyright says public domain
