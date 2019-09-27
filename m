From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Fri, 27 Sep 2019 18:42:10 +0000
Message-ID: <68265.c536054351@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-536054351
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note, as a de-facto lead on ARM stuff.

 * The derivation is not expected to be kept and supported when the raspberry pi 4 is going to be supported by mainline kernel+u-boot.
 * Do not backport this to 19.09, and hopefully this can be removed before the 20.03 branch-off.

This is a convenience for the arguably most popular aarch64 platform, and we don't intend to add and keep board-specific builders in Nixpkgs. Generic and mainline support is preferred.
