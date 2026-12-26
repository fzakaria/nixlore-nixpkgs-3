From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: fails to build
Date: Sat, 26 Dec 2026 02:42:52 +0000
Message-ID: <607155.c8082714547@nixpkgs.nixlore.dev>
In-Reply-To: <607155@nixpkgs.nixlore.dev>
References: <607155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607155#issuecomment-8082714547
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226024252.GRilnTEBcUExSRibmrlRFgz5LDfs2rSD8yGMSWQTkHE@z>

failed hydra build is at https://hydra.nixos.org/build/358298028, next time you can run `hydra-check prusa-slicer` to get this link. (also this is a build failure, not a bug.)

Seems like the issue was fixed in unstable via https://github.com/prusa3d/PrusaSlicer/commit/eb049a6fac133d827a2316de2b7bfe31bc42dc6e but they didn't backport it to the stable branch
