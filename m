From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbtop: init at 1.0
Date: Fri, 30 Aug 2019 12:56:08 +0000
Message-ID: <67758.rc319499122@nixpkgs.nixlore.dev>
In-Reply-To: <67758.patch.93a27dbe9f4c@nixpkgs.nixlore.dev>
References: <67758@nixpkgs.nixlore.dev> <67758.patch.93a27dbe9f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67758#discussion_r319499122
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbtop/default.nix b/pkgs/os-specific/linux/usbtop/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libpcap boost ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/aguinet/usbtop";
> +    description = "top-like utility that shows an estimated instantaneous bandwidth on USB buses and devices";

Description should be capitalised
