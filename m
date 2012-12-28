From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Raspberry-Pi stdenvLinux support
Date: Fri, 28 Dec 2012 16:25:07 +0000
Message-ID: <234.c11735239@nixpkgs.nixlore.dev>
In-Reply-To: <234@nixpkgs.nixlore.dev>
References: <234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234#issuecomment-11735239
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ee2f05d683cfdfe6169263d9185fbd0f76303d68 (+nixImpure) builds a proper stdenv, with hardfp vfpv2. It builds a mpg123 that takes 5% of cpu to play a 320kbps mp3: /nix/store/m8df5nr1kg6q72ndlk9718c0xql15miw-mpg123-1.12.3/bin/mpg123
