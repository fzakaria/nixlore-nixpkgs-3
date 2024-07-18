From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metrics job: requiring more RAM now
Date: Thu, 18 Jul 2024 08:08:51 +0000
Message-ID: <52436.c2235891207@nixpkgs.nixlore.dev>
In-Reply-To: <52436@nixpkgs.nixlore.dev>
References: <52436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52436#issuecomment-2235891207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And 16G doesn't suffice anymore.  Growth over time:
https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nix-env.qaDrv.maxresident


I'll need to look whether that machine is upgradeable to more RAM.  (Such a change would most likely not affect the timings significantly.)  For now I unblocked it by PR #328115
