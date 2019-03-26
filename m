From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 2019-05-03
Date: Tue, 26 Mar 2019 04:20:04 +0000
Message-ID: <58312.rc268938726@nixpkgs.nixlore.dev>
In-Reply-To: <58312.patch.74cdd032c69f@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev> <58312.patch.74cdd032c69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312#discussion_r268938726
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-DYUZU_USE_BUNDLED_UNICORN=ON"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Experimental open-source emulator for the Nintendo Switch";
> +    homepage = https://yuzu-emu.org;
> +    license = licenses.gpl2Plus;
> +    branch = "master";

What is this for?
