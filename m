From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add kde5.kdenlive again
Date: Fri, 12 Aug 2016 13:34:53 +0000
Message-ID: <13820.c239447518@nixpkgs.nixlore.dev>
In-Reply-To: <13820@nixpkgs.nixlore.dev>
References: <13820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13820#issuecomment-239447518
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, NIX_PROFILES seems to solve all for me.

I can run it in master this way:
NIX_PROFILES=/nix/store/hrc9l5pj2p7xfqilslpaxy4a2gp6q7rs-kde-env-kdenlive-16.04.3 result/bin/kdenlive

Not very nice. I guess the kde pieces are meant only for nixos kde users, not non-kde users that want to run kde programs.
