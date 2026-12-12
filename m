From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-clip: init at 2.5.0
Date: Sat, 12 Dec 2026 17:02:48 +0000
Message-ID: <599953.rc4899573449@nixpkgs.nixlore.dev>
In-Reply-To: <599953.patch.fa72b3f20552@nixpkgs.nixlore.dev>
References: <599953@nixpkgs.nixlore.dev> <599953.patch.fa72b3f20552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599953#discussion_r4899573449
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212170248._AOwlLDIbJ4gtcCfk85Cel_aY-uBSG13mohpRi_hiuM@z>

> diff --git a/pkgs/desktops/lxqt/lxqt-clip/default.nix b/pkgs/desktops/lxqt/lxqt-clip/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  kwindowsystem,
> +  kguiaddons,
> +  liblxqt,
> +  libqtxdg,
> +  lxqt-build-tools,
> +  lxqt-themes,

```suggestion
```
remove unused argument
