From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Wed, 03 May 2017 02:09:44 +0000
Message-ID: <23620.c298808440@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#issuecomment-298808440
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't able to derive a successful nix package which works outside of qtSubmodule or to decipher how qtSubmodule works at all to extract the necessary parts.

If it doesn't work just by changing `qtSubmodule` to `stdenv.mkDerivation`, then you need all of `qtSubmodule`.
