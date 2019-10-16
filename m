From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasma-5: 5.16.5 -> 5.17.0
Date: Wed, 16 Oct 2019 19:12:14 +0000
Message-ID: <71232.c542849636@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232#issuecomment-542849636
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in this patch `pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch`

And the startup scripts are in `plasma-workspace-5.17.0/startkde`:
`startkde.cmake` is now `startplasma-x11.cpp`
`startplasma.cmake` is now `startplasma.cpp`
`startplasmacompositor.cmake` is now `startplasma-wayland.cpp` and `startplasma-waylandsession.cpp`
