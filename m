From: "TheBadFella" <TheBadFella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pinchflat-ngx: 2026.11.2 -> 2026.12.0
Date: Wed, 16 Dec 2026 02:06:52 +0000
Message-ID: <603031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603031
X-GitHub-Login: TheBadFella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216020652.H5VrDIiDJKtQMdVZpkjIunCILUZIzuNWvO7TonAXoak@z>

I maintain Pinchflat-ngx and would like to bring the 2026.12.0 release to Nixpkgs.

The update uses Elixir 1.20 and Erlang/OTP 29 to match the upstream release. The previous toolchain failed to compile the codec preferences module. The package now installs the bundled yt-dlp codec-order plugin and gives the app access to QuickJS-NG and FFmpeg.

I refreshed the source, Mix, and Yarn hashes with nix-update. The package built on x86_64-linux, and an offline check found the bundled plugin and ran QuickJS-NG, FFmpeg, and yt-dlp.

<https://github.com/TheBadFella/Pinchflat-NGX/releases/tag/2026.12.0>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603031
base-commit: ae05e32e1d068ec76a68381240fce79149b96556
