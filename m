From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Tue, 06 Aug 2019 21:47:33 +0000
Message-ID: <65291.rc311289838@nixpkgs.nixlore.dev>
In-Reply-To: <65291.rc311285300@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.rc311285300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r311289838
X-GitHub-Login: jtojnar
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

You are right, it is in the submodule which I did not have checked out.
