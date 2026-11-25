From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Wed, 25 Nov 2026 08:26:44 +0000
Message-ID: <584562.c7157033237@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7157033237
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125082644.6KW9AtGAuO-oPVoOveqJ3KM7HpBJwFta4DNpny_zxBQ@z>

@endgame & @jboyens could one of you test this again as we should be able to get WebGL up and running for you guys without the `graphics.nix` patch.

For this you just need to build this PR only (so just ladybird itself). Let me know if it fully works now.
