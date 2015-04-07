From: "benmos" <benmos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Tue, 07 Apr 2015 13:34:01 +0000
Message-ID: <5623.c90555757@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-90555757
X-GitHub-Login: benmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting though that the _nix-shell_ behaviour used here relies on the "_.drv_" file having an absolute path (and ending in "_.drv_") to prevent _nix-shell_ from trying to interpret it as Nix code.

This _nix-shell_ behaviour is also - AFAICS - undocumented.
