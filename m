From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 22:05:20 +0000
Message-ID: <36192.c369747229@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369747229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36192&attempt_id=8a0e29cf-41fe-4798-8c3a-33047ae77342)

Partial log (click to expand)
```
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view/zip.hpp
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view/zip_with.hpp
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view.hpp
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view_adaptor.hpp
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view_facade.hpp
-- Installing: /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/include/range/v3/view_interface.hpp
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5/lib
patching script interpreter paths in /nix/store/907a4w4fds893z3iir6adnjhrkvdw99n-range-v3-0.3.5
```
