From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Wed, 10 Jul 2019 12:49:05 +0000
Message-ID: <64520.rc302046484@nixpkgs.nixlore.dev>
In-Reply-To: <64520.rc301783504@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.rc301783504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r302046484
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16yfw85r6my14vbrf9g2hj5p7ivgjvrd16s9prsjzqj9k8qikch2";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ mock ];

That's a good question. I'll remove it and RTFM.
