From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 04:12:32 +0000
Message-ID: <50293.c438531178@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438531178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=6590942e-4e09-42c6-a3f6-47d368a4a1e7)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
  CXX Swiften/FileTransfer/SOCKS5BytestreamClientSession.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamProxiesManager.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamProxyFinder.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamRegistry.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamServer.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamServerManager.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamServerPortForwardingUser.o
  CXX Swiften/FileTransfer/SOCKS5BytestreamServerResourceUser.o
building of '/nix/store/0d5z29a5f1akg7348zkxcnqyy2im64wk-swift-im-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/0d5z29a5f1akg7348zkxcnqyy2im64wk-swift-im-4.0.2.drv', '/nix/store/dxpdqsq795anzqkab8cip82w61d79ipd-wxmupen64plus-0.3.drv', '/nix/store/qz800kh01mz70982s64846j60qqpphf5-swiften-4.0.2.drv', '/nix/store/s3c4jv6666nwvdgbvypfa3w4qyvnq2yn-gpsd-3.16.drv', '/nix/store/ypiagr05942x5wcpfmgqlcl23bph48xp-mongodb-3.4.10.drv' failed
```
