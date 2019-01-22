From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 17:01:34 +0000
Message-ID: <54463.rc249873020@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249851557@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249851557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249873020
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/srt/default.nix b/pkgs/development/libraries/srt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0cv73j9c8024p6pg16c4hiryiv4jpgrfj2xhfdaprsikmkdnygmz";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ openssl ];
> +
> +  configurePhase = "cmake . -DCMAKE_INSTALL_PREFIX=$out";

Thanks for clarification; maybe it is because of build dir, no idea.
