From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-safeupdate: init at 1.2
Date: Tue, 11 Jun 2019 15:47:27 +0000
Message-ID: <62907.rc292528521@nixpkgs.nixlore.dev>
In-Reply-To: <62907.rc292458002@nixpkgs.nixlore.dev>
References: <62907@nixpkgs.nixlore.dev> <62907.rc292458002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62907#discussion_r292528521
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.2";
> +
> +  buildInputs = [ postgresql ];
> +
> +  src = fetchFromGitHub {
> +    owner  = "eradman";
> +    repo   = pname;
> +    rev    = "${pname}-${version}";

@marsam Done!
