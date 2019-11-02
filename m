From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Sat, 02 Nov 2019 12:35:00 +0000
Message-ID: <68973.rc341809768@nixpkgs.nixlore.dev>
In-Reply-To: <68973.rc341805865@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.rc341805865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r341809768
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      psycopg2
> +   ];
> +
> +   checkInputs = [
> +      flask_testing
> +   ];
> +
> +   passthru.tests = {

https://github.com/NixOS/nixpkgs/pull/44439
