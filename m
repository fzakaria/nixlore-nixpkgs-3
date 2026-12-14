From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: passthru prjxrayDb
Date: Mon, 14 Dec 2026 08:49:47 +0000
Message-ID: <601944.c7692834470@nixpkgs.nixlore.dev>
In-Reply-To: <601944@nixpkgs.nixlore.dev>
References: <601944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601944#issuecomment-7692834470
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that https://github.com/openXC7/nextpnr-xilinx is archived now. Development continues in openXC7/nextpnr.

But nextpnr is taken, since openXC7/nextpnr is a fork of YosysHQ/nextpnr: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/nextpnr/package.nix
