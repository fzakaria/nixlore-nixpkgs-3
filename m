From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 22 May 2019 00:20:46 +0000
Message-ID: <61321.c494605885@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-494605885
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `enable efi on aarch64`. Tested the build, native works (as expected) though looks like the issues with cross-compilation still happen.

Though, through a cursory look I *think* it's a meson misconfiguration in Nixpkgs for cross. Currently looking more in depth.
