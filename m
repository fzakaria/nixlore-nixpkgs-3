From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Sat, 02 Jun 2018 12:25:27 +0000
Message-ID: <41365.c394083798@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394083798
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During my work:

1. Is our Xorg packages more granular in some way to other distributions?
https://www.archlinux.org/packages/extra/x86_64/at-spi2-core/

I see that not developers, not packages in other distros do not use: `xextproto libSM libICE` for this package.

2. Do we need include API documentation generation for the package?
As a general rule, do we include developer-related documentation.

3. Since I would include D-Bus:
Is this really needed:

https://github.com/NixOS/nixpkgs/blob/c30bd1c1316d778ad7eb53973232f1a929f6e878/pkgs/development/libraries/at-spi2-core/default.nix#L22-L27
