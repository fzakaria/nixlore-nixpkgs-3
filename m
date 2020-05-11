From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Mon, 11 May 2020 16:00:44 +0000
Message-ID: <70754.rc423146681@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc422240558@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc422240558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r423146681
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/${qtbase.qtQmlPrefix}
> +    mv src/Ubuntu  $out/${qtbase.qtQmlPrefix}
> +  '';
> +
> +  outputs = [ "out" ];

Removed
