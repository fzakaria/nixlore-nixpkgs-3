From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Wed, 09 May 2018 14:23:06 +0000
Message-ID: <39153.rc187057170@nixpkgs.nixlore.dev>
In-Reply-To: <39153.rc186943843@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev> <39153.rc186943843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#discussion_r187057170
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix b/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      --replace "Exec=lightdm-mini-greeter" "Exec=$out/bin/lightdm-mini-greeter"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A minimal, configurable, single-user GTK3 LightDM greeter";
> +    homepage = https://github.com/prikhi/lightdm-mini-greeter;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ];

I'll be glad to.
