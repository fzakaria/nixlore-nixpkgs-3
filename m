From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemu: init at 2.6.0
Date: Mon, 18 Jan 2021 00:08:18 +0000
Message-ID: <82004.rc559260801@nixpkgs.nixlore.dev>
In-Reply-To: <82004.patch.302773e58051@nixpkgs.nixlore.dev>
References: <82004@nixpkgs.nixlore.dev> <82004.patch.302773e58051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82004#discussion_r559260801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemu/default.nix b/pkgs/applications/misc/nemu/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    homepage = "https://github.com/nemuTUI/nemu";
> +    description = "Ncurses UI for QEMU";
> +    license = stdenv.lib.licenses.bsd2;
> +    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
> +    platforms = with stdenv.lib.platforms; linux;
> +  };
> +}
> +

One final new line to much.
