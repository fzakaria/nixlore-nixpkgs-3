From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 80.0.3987.116 -> 80.0.3987.122
Date: Wed, 26 Feb 2020 03:14:28 +0000
Message-ID: <81016.c591216646@nixpkgs.nixlore.dev>
In-Reply-To: <81016@nixpkgs.nixlore.dev>
References: <81016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81016#issuecomment-591216646
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on aarch64. Tested youtube, and general browsing.

While I've been focusing on keeping the stable branch working well, I've also been building the other branches. As of this update `chromiumDev` no longer builds on aarch64 (and possibly other platforms) with the error `clang++: error: unknown argument: '-fintegrated-cc1'`.
