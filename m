From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Tue, 12 Nov 2019 23:11:22 +0000
Message-ID: <73074.rc345495298@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc344412255@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc344412255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345495298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    peewee
> +    wtforms
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} runtests.py

Right.
