From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ${pkg_install_dir}/share/pkgconfig does not in PKG_CONFIG_PATH
Date: Tue, 01 Nov 2016 19:34:03 +0000
Message-ID: <19886.c257670060@nixpkgs.nixlore.dev>
In-Reply-To: <19886@nixpkgs.nixlore.dev>
References: <19886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19886#issuecomment-257670060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `systemPackages` and stuff installed by `nix-env` isn't meant for development dependencies. `pathsToLink` is relatively small intentionally.

`nix-shell` is the simplest way for development environments with nix(os).
