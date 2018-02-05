From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Mon, 05 Feb 2018 09:08:56 +0000
Message-ID: <34589.rc165913380@nixpkgs.nixlore.dev>
In-Reply-To: <34589.patch.9d188f908ca4@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev> <34589.patch.9d188f908ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#discussion_r165913380
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parameterized/default.nix b/pkgs/development/python-modules/parameterized/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1qj1939shm48d9ql6fm1nrdy4p7sdyj8clz1szh5swwpf1qqxxfa";
> +  };
> +
> +  # Tests require some python3-isms but code works without.
> +  doCheck = isPy3k;
> +
> +  buildInputs = [ nose glibcLocales ];

checkInputs
