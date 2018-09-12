From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add licenses
Date: Wed, 12 Sep 2018 21:38:52 +0000
Message-ID: <46581.c420806835@nixpkgs.nixlore.dev>
In-Reply-To: <46581@nixpkgs.nixlore.dev>
References: <46581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46581#issuecomment-420806835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46581&attempt_id=5e32333d-19b4-4d3b-b366-55ac25caee00)

Attempted: dd_rescue, dex, libfakeXinerama, localtime, sg3_utils, vbetool, x11vnc, x2vnc, xpra

The following builds were skipped because they don't evaluate on x86_64-linux: flvtool2

Partial log (click to expand)
```
checking for references to /build in /nix/store/l3b0zlc03m17yi84ha9k2v98g6d6l6cg-localtime-2017-11-07...
/nix/store/qd34ikb2d35rgz23d3s8cm4ky90j7dwn-dd_rescue-1.99.8
/nix/store/a067s47v4dj3bdwqslgzqgl74ijgb2wv-dex-0.8.0
/nix/store/hr4gk38xrrwfrj32497chjwi3k318kgs-libfakeXinerama-0.1.0
/nix/store/l3b0zlc03m17yi84ha9k2v98g6d6l6cg-localtime-2017-11-07
/nix/store/crpay012534qiqjvx3cz8x5arb6mn75m-sg3_utils-1.42
/nix/store/my7q6fvbz4pz9k90b3nlgl6f8y4gwvdb-vbetool-1.1
/nix/store/8vbkxcy15l9cmvcd0w1zbi9x67q7am5r-x11vnc-0.9.13
/nix/store/1q30rbqrzdilsd2kzi9la1iighd5f3ma-x2vnc-1.7.2
/nix/store/1rr7k22zpmrwxf3zxqw62705a7gqk5vw-xpra-2.3.3
```
