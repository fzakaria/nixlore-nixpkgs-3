From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 19:43:19 +0000
Message-ID: <22098.rc108518789@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108480097@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108480097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108518789
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +      --replace "usr" "$PREFIX"
> +  '';
> +
> +  doCheck = false;
> +
> +  buildPhase = ''${builder}'';
> +
> +  dontStrip = true;

Not a problem, was just curious. I'll probably tinker with it a bit to get a macOS version running after you push this.
