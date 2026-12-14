From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-clip: init at 2.5.0
Date: Mon, 14 Dec 2026 19:12:01 +0000
Message-ID: <599953.rc4918706886@nixpkgs.nixlore.dev>
In-Reply-To: <599953.rc4899604630@nixpkgs.nixlore.dev>
References: <599953@nixpkgs.nixlore.dev> <599953.rc4899604630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599953#discussion_r4918706886
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-clip/default.nix b/pkgs/desktops/lxqt/lxqt-clip/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/lxqt/lxqt-clip";
> +    description = "LXQt clipboard history applet";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.linux;
> +    teams = [ lib.teams.lxqt ];
> +  };
> +}

Done
