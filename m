From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam-hardware: add uinput to boot.kernelModules
Date: Sun, 06 Oct 2019 05:03:46 +0000
Message-ID: <70499.c538712297@nixpkgs.nixlore.dev>
In-Reply-To: <70499@nixpkgs.nixlore.dev>
References: <70499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70499#issuecomment-538712297
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illegalprime Thanks!

Note that @nyanloutre reported that they didn't actually need to add `uinput` to `boot.kernelModules` in order to get their controller working (but @lhindir and I did): https://github.com/NixOS/nixpkgs/issues/70471#issuecomment-538674194 and https://github.com/NixOS/nixpkgs/issues/70471#issuecomment-538693426
