From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 16 Feb 2019 21:02:31 +0000
Message-ID: <55422.rc257477019@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.8fb48ffb55e7@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.8fb48ffb55e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257477019
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCLI11_TESTING=OFF"
> +  ];
> +
> +  buildPhase = ''
> +    cmake . $cmakeFlags
> +  '';

try to keep the default buildPhase
