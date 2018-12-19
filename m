From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"
Date: Wed, 19 Dec 2018 08:39:47 +0000
Message-ID: <52512.c448513249@nixpkgs.nixlore.dev>
In-Reply-To: <52512@nixpkgs.nixlore.dev>
References: <52512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52512#issuecomment-448513249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will most likely need a patch like https://github.com/dtzWill/nixpkgs/blob/1b5de09e7f100b0413ef7e71827c6871e8295bc6/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch until meson supports setting different install options, see https://github.com/hughsie/fwupd/issues/800
