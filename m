From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox, firefox-bin: 59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr [Critical security fixes]
Date: Sun, 18 Mar 2018 02:39:59 +0000
Message-ID: <37208.c373968459@nixpkgs.nixlore.dev>
In-Reply-To: <37208@nixpkgs.nixlore.dev>
References: <37208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37208#issuecomment-373968459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37208&attempt_id=05b17f6c-6e1e-4fc7-a921-fc5b8d2042c8)

Attempted: firefox, firefox-esr

The following builds were skipped because they don't evaluate on x86_64-linux: firefox-bin

Partial log (click to expand)
```
   Compiling encoding_glue v0.1.0 (file:///build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/intl/encoding_glue)
   Compiling cubeb-pulse v0.0.2 (file:///build/mozilla-release-3db9e3d52b17563efca181ccbb50deb8660c59ae/media/libcubeb/cubeb-pulse-rs)
   Compiling cose-c v0.1.5
   Compiling rayon v0.8.2
   Compiling mio-uds v0.6.4
   Compiling cssparser v0.23.2
   Compiling synstructure v0.5.2
building of '/nix/store/fiibz7qbkjg398idshs6jspfk2bi58ia-firefox-unwrapped-59.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sl0ic04d6n7d8y9g5v7hfmd32r75ci62-firefox-59.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/29y49fsjcyrwhslfw97yypyhmmk72kal-firefox-52.7.2esr.drv', '/nix/store/sl0ic04d6n7d8y9g5v7hfmd32r75ci62-firefox-59.0.1.drv' failed
```
