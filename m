From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: Switch dependency to beautifulsoup-3
Date: Mon, 13 Nov 2017 03:04:17 +0000
Message-ID: <31581.c343797626@nixpkgs.nixlore.dev>
In-Reply-To: <31581@nixpkgs.nixlore.dev>
References: <31581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31581#issuecomment-343797626
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler I introduced a regression in `anki` by bumping up the package version to `beatifulsoup4` and this was only caught at runtime, not by the build.

This PR is reinstating the old dependency (but locally in `anki` instead of `python-packages.nix`).
