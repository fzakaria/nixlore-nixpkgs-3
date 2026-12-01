From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libva{,-minimal}: migrate to by-name
Date: Tue, 01 Dec 2026 19:16:17 +0000
Message-ID: <594598.rc4759558280@nixpkgs.nixlore.dev>
In-Reply-To: <594598.patch.be93c2c381b0@nixpkgs.nixlore.dev>
References: <594598@nixpkgs.nixlore.dev> <594598.patch.be93c2c381b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594598#discussion_r4759558280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201191617.-vXtnjyh477H2xz8IYoiTOdasrZMz22JZ2-PbgQB0zk@z>

> diff --git a/pkgs/by-name/li/libva-minimal/package.nix b/pkgs/by-name/li/libva-minimal/package.nix
> @@ -7,7 +7,7 @@
>    ninja,
>    wayland-scanner,
>    libdrm,
> -  minimal ? false,
> +  minimal ? true,

I think we should keep the current value and just swap libva with libva-minimal
