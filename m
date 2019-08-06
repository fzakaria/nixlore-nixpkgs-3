From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Tue, 06 Aug 2019 21:43:23 +0000
Message-ID: <65291.rc311288380@nixpkgs.nixlore.dev>
In-Reply-To: <65291.rc311285300@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.rc311285300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r311288380
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpm-ostree/default.nix b/pkgs/tools/misc/rpm-ostree/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
>      libcap ostree rpm glib systemd polkit bubblewrap
>      json-glib libarchive libsolv librepo
>      pcre check python
> +     # libdnf
> +    json_c libmodulemd_1 utillinux sqlite cppunit

The comment above says `libdnf` because there's the subproject https://github.com/rpm-software-management/libdnf/tree/8a6b5837bb868ee398cd5bfc76a1d9668da0a050 that I believe depends on it.
