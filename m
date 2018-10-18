From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:30:42 +0000
Message-ID: <48637.rc226486270@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226486270
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/extra-elementary-contracts/default.nix b/pkgs/desktops/elementary/extra-elementary-contracts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Extra contractor files for elementary";
> +    homepage = https://github.com/worldofpeace/extra-elementary-contracts;
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ worldofpeace ];
> +    platforms = platforms.linux;
> +  };
> +}

Missing final `\n`
