From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tayga: init at 0.9.2
Date: Mon, 18 Mar 2019 17:21:10 +0000
Message-ID: <57048.rc266553545@nixpkgs.nixlore.dev>
In-Reply-To: <57048.rc266182286@nixpkgs.nixlore.dev>
References: <57048@nixpkgs.nixlore.dev> <57048.rc266182286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57048#discussion_r266553545
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "tayga";
> +
> +  src = fetchurl {
> +    url= "http://www.litech.org/${pname}/${pname}-${version}.tar.bz2";
> +    sha256 = "1700y121lhvpna49bjpssb7jq1abj9qw5wxgjn8gzp6jm4kpj7rb";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake ];

Nice, thanks for the hint.
