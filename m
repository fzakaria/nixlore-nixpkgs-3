From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Fri, 22 Mar 2019 21:28:16 +0000
Message-ID: <57838.rc268345566@nixpkgs.nixlore.dev>
In-Reply-To: <57838.rc268289847@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.rc268289847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r268345566
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    # desktop item
> +    mkdir -p "$out/share"
> +    ln -s "${desktopItem}/share/applications" "$out/share/applications"
> +
> +    # executable wrapper
> +    mkdir -p "$out/bin"
> +    cat > "$out/bin/${executableName}" <<EOF

Replaced.
