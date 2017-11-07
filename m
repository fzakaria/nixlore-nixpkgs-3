From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 11:22:38 +0000
Message-ID: <31346.rc149338845@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149330427@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149330427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149338845
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, withManual ? false
> +, withGsl ? false
> +
> +# --enable-examples
> +, withExamples ? false
> +
> +# --enable-tests
> +, withTests ? true

Agreed
