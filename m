From: "petrodavi" <petrodavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Sun, 15 Mar 2020 17:16:33 +0000
Message-ID: <74998.rc392693616@nixpkgs.nixlore.dev>
In-Reply-To: <74998.rc354151654@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.rc354151654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r392693616
X-GitHub-Login: petrodavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1pvpca59z5rcir7lz2yimwiqjvd8yhnwjskxna2bslyfwv996d8w";
> +  };
> +
> +  doCheck = true;

Looks like there are no tests in the repo. The only thing seems to be some style check, which I'm not really performing here then.
