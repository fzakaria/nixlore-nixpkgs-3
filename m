From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 08:53:27 +0000
Message-ID: <550761.rc4677564893@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743779949@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743779949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r4677564893
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124085327.dtiwupHQ2rbnyFL4TFP6sH6eBA3SXPbxoODbI4YABwM@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
> @@ -59,12 +59,13 @@ qtModule {
>    ];
>  
>    cmakeFlags = [
> -    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
> +    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"

I won't insist on this commit separation issue, marking as resolved.
