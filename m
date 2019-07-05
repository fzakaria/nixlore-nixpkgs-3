From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Fri, 05 Jul 2019 01:51:47 +0000
Message-ID: <32823.rc300520249@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r300520249
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuntox/default.nix b/pkgs/tools/networking/tuntox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      Tuntox is a program which forwards TCP connections over the Tox protocol.
> +      This allows low-latency access to distant machines behind a NAT you can't
> +      control or with a dynamic IP address.
> +    '';
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ fgaz ];
> +    homepage = https://github.com/gjedeer/tuntox;

Please quote.
