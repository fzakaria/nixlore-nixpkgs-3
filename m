From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Sat, 08 Jun 2019 17:46:04 +0000
Message-ID: <62739.rc291814306@nixpkgs.nixlore.dev>
In-Reply-To: <62739.rc291786012@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.rc291786012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291814306
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "Documentation generator for D";
> +    homepage = "https://github.com/adamdruppe/adrdox";
> +    license = licenses.boost;
> +    maintainers = [ maintainers.chloekek ];
> +
> +    # The Makefile passes -m64 to DMD, which causes it to generate a 64-bit
> +    # executable. This hints at doc2 not working on other platforms?
> +    platforms = platforms.x86_64;

I don't see the harm in doing that If it does not change the x64 version
