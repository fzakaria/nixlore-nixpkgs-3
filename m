From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Mon, 28 Dec 2026 14:34:29 +0000
Message-ID: <606792.rc5075078179@nixpkgs.nixlore.dev>
In-Reply-To: <606792.patch.727e778437d3@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev> <606792.patch.727e778437d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792#discussion_r5075078179
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix

`meta.license` needs updated to include Apache 2.0 per [LICENSE.md][1] included with the vendored Foundation macros.

[1]: https://github.com/xtool-org/OpenAppleMacros/blob/4c5d7cad3c01f50629ac06141a112bcdaf17a77e/Sources/FoundationMacros/Vendored/LICENSE.md
