From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: init at unstable-2019-07-31
Date: Tue, 20 Aug 2019 10:19:09 +0000
Message-ID: <67053.rc315613631@nixpkgs.nixlore.dev>
In-Reply-To: <67053.patch.e06d89ab598a@nixpkgs.nixlore.dev>
References: <67053@nixpkgs.nixlore.dev> <67053.patch.e06d89ab598a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67053#discussion_r315613631
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhubctl/default.nix b/pkgs/tools/misc/uhubctl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "uhubctl";
> +    rev = "1961aa02e9924a54a6219d16c61a0beb0d626e46";
> +    sha256 = "15mvqp1xh079nqp0mynh3l1wmw4maa320pn4jr8bz7nh3knmk0n1";
> +  };
> +
> +  buildInputs = [ libusb ];
> +
> +  installFlags = [ "DESTDIR=$(out)" "prefix=" ];

https://github.com/NixOS/nixpkgs/issues/65718
