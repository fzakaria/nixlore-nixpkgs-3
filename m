From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 21:03:20 +0000
Message-ID: <68947.rc365429267@nixpkgs.nixlore.dev>
In-Reply-To: <68947.rc365428150@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev> <68947.rc365428150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#discussion_r365429267
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbed-os-tools/default.nix b/pkgs/development/python-modules/mbed-os-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/ARMmbed/mbed-os-tools;
> +    description = "List processing tools and functional utilities";
> +    license = licenses.apache2;

Thanks for such a quick review! :racing_car: 
Didn't expect that :sweat_smile:, fixing these and updating the packages atm
