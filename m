From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Sun, 14 Apr 2019 15:50:02 +0000
Message-ID: <53013.rc275162786@nixpkgs.nixlore.dev>
In-Reply-To: <53013.rc253976468@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.rc253976468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r275162786
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin \
> +             $out/opt/${strippedName} \
> +             $out/share/icons
> +
> +    cp -r . $out/opt/${strippedName}/
> +
> +    cat <<EOF > $out/bin/${strippedName}

@corngood  ping
