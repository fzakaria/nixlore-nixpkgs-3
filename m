From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-safeupdate: init at 1.2
Date: Mon, 10 Jun 2019 23:06:52 +0000
Message-ID: <62907.rc292224671@nixpkgs.nixlore.dev>
In-Reply-To: <62907.r247886766@nixpkgs.nixlore.dev>
References: <62907@nixpkgs.nixlore.dev> <62907.r247886766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62907#discussion_r292224671
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg-safeupdate.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ postgresql ];
> +
> +  src = fetchFromGitHub {
> +    owner  = "eradman";
> +    repo   = pname;
> +    rev    = "${pname}-${version}";
> +    sha256 = "010m57jcv5v8pyfm1cqs3a306y750lvnvla9m5d98v5vdx3349jg";

I'm getting a different hash `0v4mf013a25fz8p2rw4vh0c9q6m1zddvm05grpawrwkaw33hjh7a`
