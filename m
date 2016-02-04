From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: set-source-date-epoch-to-latest.sh uses non-portable 'stat -c'
Date: Thu, 04 Feb 2016 05:31:28 +0000
Message-ID: <12809.c179649709@nixpkgs.nixlore.dev>
In-Reply-To: <12809@nixpkgs.nixlore.dev>
References: <12809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12809#issuecomment-179649709
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Reading up on https://github.com/NixOS/nixpkgs/commit/81e530a7499e3f06bec13b6ec974d0f1e3a4ab84 it seems this is my bad. Since the toolchain used in nix is going to have the appropriate version of 'stat', this entire issue is a red herring and isn't a problem. Hence the removal of the check.

Apologies for the noise generated - closing.
