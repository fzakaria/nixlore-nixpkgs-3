From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: init at 2.1.2.1
Date: Fri, 29 Sep 2017 09:14:18 +0000
Message-ID: <29499.rc141823409@nixpkgs.nixlore.dev>
In-Reply-To: <29499.patch.812ddbf4068e@nixpkgs.nixlore.dev>
References: <29499@nixpkgs.nixlore.dev> <29499.patch.812ddbf4068e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29499#discussion_r141823409
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "QtWebEngine based cross-platform web browser";
> +    homepage    = https://community.kde.org/Incubator/Projects/Falkon;
> +    license     = licenses.gpl3;
> +    maintainers = with maintainers; [ peterhoeg ];
> +  };

Could you add platforms?
