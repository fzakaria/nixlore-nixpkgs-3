From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Fri, 27 Mar 2020 10:13:32 +0000
Message-ID: <83438.rc399160009@nixpkgs.nixlore.dev>
In-Reply-To: <83438.rc398809418@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.rc398809418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r399160009
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}
> +    cp -r . $out/share/discourse
> +  '';
> +
> +  passthru = {
> +    inherit rubyEnv;
> +  };

Done
