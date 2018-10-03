From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vc: 1.3.3 -> 1.4.0
Date: Wed, 03 Oct 2018 08:08:44 +0000
Message-ID: <47711.c426548193@nixpkgs.nixlore.dev>
In-Reply-To: <47711@nixpkgs.nixlore.dev>
References: <47711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47711#issuecomment-426548193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47711&attempt_id=747c9baa-8b41-451c-8e55-e67e5bf12375)

Attempted: vc

Partial log (click to expand)
```
-- Installing: /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0/lib/cmake/Vc/OptimizeForArchitecture.cmake
-- Installing: /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0/lib/cmake/Vc/FindVc.cmake
-- Installing: /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0/lib/cmake/Vc/VcConfig.cmake
-- Installing: /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0/lib/cmake/Vc/VcConfigVersion.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0/lib
patching script interpreter paths in /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0
checking for references to /build in /nix/store/sjlqp8f1sapdcvagvkdygpr365933fqd-Vc-1.4.0...
```
