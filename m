From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Sat, 11 Nov 2017 15:50:40 +0000
Message-ID: <22789.rc150386493@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d013f7f5b777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r150386493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lesscpy/default.nix b/pkgs/development/python-modules/lesscpy/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.12.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1dcql1bgh70a9avbx9b8mq9gzdp76v8bszlik96x3rf6xxbjfmaw";
> +  };
> +
> +  buildInputs = [ pytest ];

checkInputs
