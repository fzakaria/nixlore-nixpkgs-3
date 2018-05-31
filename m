From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 05:59:22 +0000
Message-ID: <41261.rc191995939@nixpkgs.nixlore.dev>
In-Reply-To: <41261.rc191991084@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.rc191991084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r191995939
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mininet";
> +    repo = "mininet";
> +    rev = version;
> +    sha256 = "18w9vfszhnx4j3b8dd1rvrg8xnfk6rgh066hfpzspzqngd5qzakg";
> +  };
> +
> +  patches = [ ./test.patch ];

It mostly changes the makefile so makefile.patch ?
