From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl.sh: init at 2.9.5-1
Date: Sat, 23 Sep 2017 10:07:45 +0000
Message-ID: <29694.rc140630515@nixpkgs.nixlore.dev>
In-Reply-To: <29694.rc140630465@nixpkgs.nixlore.dev>
References: <29694@nixpkgs.nixlore.dev> <29694.rc140630465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29694#discussion_r140630515
X-GitHub-Login: etu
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

Sure, I can do that. I will amend and push that together with the version fix.
