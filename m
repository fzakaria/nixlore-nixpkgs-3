From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sat, 09 May 2020 08:58:25 +0000
Message-ID: <82342.c626132335@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-626132335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do that.  Maybe first base this on a commit that has lots of binaries (and few failures), so you can run Hydra comparisons more easily?  And I assume `x86_64-linux` suffices and nixpkgs type (i.e. without OS tests)?
