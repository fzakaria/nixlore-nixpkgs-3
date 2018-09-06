From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbutilxrm: 1.2 -> 1.3
Date: Thu, 06 Sep 2018 14:53:45 +0000
Message-ID: <46156.c419124295@nixpkgs.nixlore.dev>
In-Reply-To: <46156@nixpkgs.nixlore.dev>
References: <46156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46156#issuecomment-419124295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46156&attempt_id=19545b0c-f128-4ea3-af7e-dfed803dbd16)

Attempted: xcbutilxrm

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 xcb-xrm.pc '/nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3/include/xcb'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 include/xcb_xrm.h '/nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3/include/xcb'
make[1]: Leaving directory '/private/tmp/nix-build-xcb-util-xrm-1.3.drv-0/xcb-util-xrm-1.3'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3/lib
patching script interpreter paths in /nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3
/nix/store/ijycdyjh70d6yi1y4r87jm0789h6lm6k-xcb-util-xrm-1.3
```
