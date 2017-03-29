From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Wed, 29 Mar 2017 09:21:07 +0000
Message-ID: <23333.rc108628876@nixpkgs.nixlore.dev>
In-Reply-To: <23333.rc108588196@nixpkgs.nixlore.dev>
References: <23333@nixpkgs.nixlore.dev> <23333.rc108588196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333#discussion_r108628876
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qt5ct.nix b/nixos/modules/programs/qt5ct.nix
> @@ -0,0 +1,31 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  ###### implementation
> +  config = mkIf config.programs.qt5ct.enable {
> +    environment.variables.QT_QPA_PLATFORMTHEME = [ "qt5ct" ];

Fixed now.
