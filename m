From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Wed, 10 Jul 2019 12:02:29 +0000
Message-ID: <64523.rc302027597@nixpkgs.nixlore.dev>
In-Reply-To: <64523.rc301776866@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev> <64523.rc301776866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#discussion_r302027597
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.5.6";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/4d/46/44aff307e370e873ebb44dd8e9a1bcde10ddd1e55779361a5654d273d939/django-simple-captcha-0.5.6.zip";
> +    sha256 = "02sbbsjlxa445hdfpxj4wmy1ynfj1vj0xblqhs7r05a2pbl3dzfn";
> +  };
> +
> +  doCheck = false;

There's no much to explain, I just wasn't able to run them :)
Updated the code as per [this](https://github.com/NixOS/nixpkgs/pull/64523#discussion_r301790920) suggestion
