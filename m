From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 07:21:17 +0000
Message-ID: <49376.rc232552896@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc232465798@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc232465798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232552896
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    longDescription = ''
> +      NetLogo is a multi-agent programmable modeling environment. It is used by
> +      many tens of thousands of students, teachers and researchers worldwide.
> +    '';
> +    homepage = https://ccl.northwestern.edu/netlogo/index.shtml;
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.dpaetzel ];
> +    platforms = stdenv.lib.platforms.linux;

Yup, my mistake. Thank you!
