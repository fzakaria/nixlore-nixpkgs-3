From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sat, 23 Sep 2017 10:02:09 +0000
Message-ID: <29694.rc140630465@nixpkgs.nixlore.dev>
In-Reply-To: <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.patch.02d9d40d99d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140630465
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/testssl/default.nix b/pkgs/applications/networking/testssl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    longDescription = ''
> +      testssl.sh is a free command line tool which checks a server's service on
> +      any port for the support of TLS/SSL ciphers, protocols as well as recent
> +      cryptographic flaws and more.
> +    '';
> +    homepage = https://testssl.sh/;
> +    license = licenses.gpl2;
> +  };

A maintainer must be set, did you want to maintain this package?
