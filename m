From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager_dmenu: init at unstable-2017-04-13
Date: Wed, 01 Mar 2017 08:23:56 +0000
Message-ID: <23321.rc103631133@nixpkgs.nixlore.dev>
In-Reply-To: <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
References: <23321@nixpkgs.nixlore.dev> <23321.patch.4c6d267ae888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23321#discussion_r103631133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager_dmenu/default.nix b/pkgs/tools/networking/networkmanager_dmenu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${pygobject3})"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description  = "Small script to manage NetworkManager connections with dmenu instead of nm-applet";
> +    homepage     = https://github.com/firecat53/networkmanager-dmenu;
> +    license      = stdenv.lib.licenses.mit;
> +    maintainers  = [ ];

Do you want to maintain this package?
