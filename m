From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Tue, 22 Aug 2017 23:48:33 +0000
Message-ID: <27946.c324182084@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-324182084
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see the hydra test jobs here:

https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents

Only one is broken now to fix we need a new nixStable release:

NixOS/nix#1526
