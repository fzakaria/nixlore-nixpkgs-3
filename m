From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-ranged-response: init at 0.2.0
Date: Wed, 10 Jul 2019 12:28:36 +0000
Message-ID: <64521.rc302037813@nixpkgs.nixlore.dev>
In-Reply-To: <64521.rc301778498@nixpkgs.nixlore.dev>
References: <64521@nixpkgs.nixlore.dev> <64521.rc301778498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64521#discussion_r302037813
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ranged-response/default.nix b/pkgs/development/python-modules/django-ranged-response/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "11gr3jpmb5rvg3scv026kjwwkmnxwivgq5ypxadnnc9p58szy7zp";
> +  };
> +
> +  doCheck = false;

Updated as per your suggestion and merged current PR into the related https://github.com/NixOS/nixpkgs/pull/64523. Thanks!
