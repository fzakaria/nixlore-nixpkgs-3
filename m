From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ODROID-XU{3,4} support
Date: Mon, 20 Mar 2017 08:55:48 +0000
Message-ID: <24112.c287703587@nixpkgs.nixlore.dev>
In-Reply-To: <24112@nixpkgs.nixlore.dev>
References: <24112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24112#issuecomment-287703587
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is not as convenient as it may be because one doesn't usually have an ARM board to build a package for another ARM board (U-Boot is required to be built on the native platform now). Not sure if this can be done better without adding cross-compiled U-Boot derivations to nixpkgs.
