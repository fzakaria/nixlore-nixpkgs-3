From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Mon, 08 Jul 2019 18:46:22 +0000
Message-ID: <64453.rc301246597@nixpkgs.nixlore.dev>
In-Reply-To: <64453.rc301236458@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.rc301236458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301246597
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/Martchus/cpp-utilities;
> +    description = "Common C++ classes and routines used by my applications such as argument parser, IO and conversion utilities";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ doronbehar ];
> +  };

Good question! I am not sure either.
Hello, @marsam Could you help us? Could you please give us some suggestions?
Thank you very much!!
