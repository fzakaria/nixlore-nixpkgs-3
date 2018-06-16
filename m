From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brightnessctl: init at 0.3.2
Date: Sat, 16 Jun 2018 19:27:51 +0000
Message-ID: <42102.rc195910453@nixpkgs.nixlore.dev>
In-Reply-To: <42102.rc195910250@nixpkgs.nixlore.dev>
References: <42102@nixpkgs.nixlore.dev> <42102.rc195910250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42102#discussion_r195910453
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D brightnessctl $out/bin
> +    install -D brightnessctl.1 $out/share/man/man1
> +    install -D 90-brightnessctl.rules $out/etc/udev/rules.d
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Hummer12007/brightnessctl";
> +    license = stdenv.lib.licenses.mit;

Thanks for the feedback. Ill work on getting them implemented.
