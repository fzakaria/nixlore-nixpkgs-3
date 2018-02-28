From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 07:13:13 +0000
Message-ID: <36108.rc171158435@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.4af9a88107bb@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.4af9a88107bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171158435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yahooweather/default.nix b/pkgs/development/python-modules/yahooweather/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    sha256 = "0bsxmngkpzvqm50i2cnxjzhpbdhb8s10ly8h5q08696cjihqdkpa";
> +  };
> +
> +  meta = with lib; {
> +    description = "Provide an interface to the Yahoo! Weather RSS feed";
> +    homepage = https://github.com/pvizeli/yahooweather;
> +    license = licenses.bsd2;
> +    maintainers = with lib.maintainers; [ peterhoeg ];

no `lib`
