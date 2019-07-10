From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Wed, 10 Jul 2019 12:47:14 +0000
Message-ID: <64520.rc302045680@nixpkgs.nixlore.dev>
In-Reply-To: <64520.rc301772306@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.rc301772306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r302045680
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.13.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16yfw85r6my14vbrf9g2hj5p7ivgjvrd16s9prsjzqj9k8qikch2";
> +  };
> +
> +  doCheck = false;

@risicle found out that tests work fine, if you fetch from github, I'll add them.
