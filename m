From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos manual: releases workflow improvements
Date: Sun, 02 Sep 2018 20:55:00 +0000
Message-ID: <45957.c417959178@nixpkgs.nixlore.dev>
In-Reply-To: <45957@nixpkgs.nixlore.dev>
References: <45957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45957#issuecomment-417959178
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * Update versionSuffix in nixos/release.nix, use git log --format=%an|wc -l to get the commit count

This seemingly isn't done anymore.

 * https://github.com/NixOS/nixpkgs/blob/release-18.03/nixos/modules/misc/version.nix
