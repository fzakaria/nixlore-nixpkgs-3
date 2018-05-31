From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Thu, 31 May 2018 07:59:14 +0000
Message-ID: <41303.c393444887@nixpkgs.nixlore.dev>
In-Reply-To: <41303@nixpkgs.nixlore.dev>
References: <41303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41303#issuecomment-393444887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41303&attempt_id=744946b3-c597-45ca-8845-aaed046d8fe6)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lwyh7cci40qgryp4c1fr639f8hzaqwvx-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/lwyh7cci40qgryp4c1fr639f8hzaqwvx-bind-9.13.0-dnsutils
checking for references to /build in /nix/store/lwyh7cci40qgryp4c1fr639f8hzaqwvx-bind-9.13.0-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/m1q8m5l2s8w62wqrbvr4nna4qmgqkz4r-bind-9.13.0-host
shrinking /nix/store/m1q8m5l2s8w62wqrbvr4nna4qmgqkz4r-bind-9.13.0-host/bin/host
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m1q8m5l2s8w62wqrbvr4nna4qmgqkz4r-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/m1q8m5l2s8w62wqrbvr4nna4qmgqkz4r-bind-9.13.0-host
checking for references to /build in /nix/store/m1q8m5l2s8w62wqrbvr4nna4qmgqkz4r-bind-9.13.0-host...
/nix/store/axgh5gbp43sypprgnkah3cq1qqa7nmf3-bind-9.13.0
```
