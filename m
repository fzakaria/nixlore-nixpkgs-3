From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Tue, 30 Jul 2019 19:53:08 +0000
Message-ID: <62708.rc308912983@nixpkgs.nixlore.dev>
In-Reply-To: <62708.rc308090945@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.rc308090945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r308912983
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cairo
> +    libsForQt511.kio
> +    libsForQt511.kservice
> +    libsForQt511.ki18n
> +    libsForQt511.kcoreaddons
> +    qt511.qtbase
> +    gdk_pixbuf
> +    qt4

Both, it contains binaries that use different UI libs.
