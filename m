From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 20:25:43 +0000
Message-ID: <84117.rc413304900@nixpkgs.nixlore.dev>
In-Reply-To: <84117.rc413304165@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev> <84117.rc413304165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413304900
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +  buildInputs = [ SDL2 qtbase python2 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://yuzu-emu.org";
> +    description = "An experimental Nintendo Switch emulator";
> +    license = with licenses; [ gpl2 cc-by-nd-30 cc0 ];
> +    maintainers = with maintainers; [ ivar ];

Of course :+1:
