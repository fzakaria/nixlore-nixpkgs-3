From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: enable strictDeps, structuredAttrs
Date: Thu, 10 Dec 2026 00:10:34 +0000
Message-ID: <600106.c7570169147@nixpkgs.nixlore.dev>
In-Reply-To: <600106@nixpkgs.nixlore.dev>
References: <600106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600106#issuecomment-7570169147
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210001034.ku4eDmFbEGvwWDC_h_Ri2AVi_rVgFOxVWp9lAZ-LoUs@z>

Are you able to pull in the -C/--connections segfault fix? I ended up running into it when [testing `nbd-client`](https://github.com/ublk-org/ublksrv/pull/218) for `ublk`; its a regression in the latest version and has a trivial fix in [this PR](https://github.com/NetworkBlockDevice/nbd/pull/204/changes/854837ec152ab60ed405001535aa1c189fa1ed7b).
