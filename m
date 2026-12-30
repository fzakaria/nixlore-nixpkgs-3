From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [Backport release-26.11] gnome: 51.1 -> 51.2
Date: Wed, 30 Dec 2026 15:36:15 +0000
Message-ID: <609170.r6562578923@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170#pullrequestreview-6562578923
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Changes should be acceptable for the release
- Verified that each changed package builds on all 3 major platforms where supported
- Verified that `nixosTests.gnome{,-extensions}` build on `x86_64-linux` and `aarch64-linux`
- Verified that the package tests of `evolution-data-server`, `libglycin`, `glycin-loaders`, `glycin-thumbnailer`, `mutter` pass on `x86_64-linux` and `aarch64-linux`
- Verified basic functionality of GNOME in an `x86_64-linux` VM

Reviewed-by: thunze <thunze@users.noreply.github.com>
