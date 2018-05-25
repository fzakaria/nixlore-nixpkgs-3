From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: matrix-synapse: 0.28.1 -> 0.30.0
Date: Fri, 25 May 2018 09:52:00 +0000
Message-ID: <41075.c392002798@nixpkgs.nixlore.dev>
In-Reply-To: <41075@nixpkgs.nixlore.dev>
References: <41075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41075#issuecomment-392002798
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To document what I tested exactly:
Since I only have my production setup, I did `services.matrix-synapse.package = pkgs.callPackage ../../pkgs/matrix-synapse.nix { };` where `../../pkgs/martix-synapse.nix {};` is the exact file that should be merged here. I also supplied the appropriate (and unchanged) `matrix-synapse.patch` from this repository.

The server is running for ~12h now and I didn't notice any breakage at any point so far.
