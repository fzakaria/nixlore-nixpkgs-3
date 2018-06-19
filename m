From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 4.0 -> 4.0.2
Date: Tue, 19 Jun 2018 07:05:38 +0000
Message-ID: <42206.c398296566@nixpkgs.nixlore.dev>
In-Reply-To: <42206@nixpkgs.nixlore.dev>
References: <42206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42206#issuecomment-398296566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42206&attempt_id=ba216b6e-a2e2-4295-adce-e66d1af131e0)

Attempted: swiften

Partial log (click to expand)
```
  CXX Swiften/FileTransfer/FileTransferManager.o
  CXX Swiften/FileTransfer/FileTransferManagerImpl.o
  CXX Swiften/FileTransfer/FileTransferOptions.o
  CXX Swiften/FileTransfer/FileTransferTransporter.o
  CXX Swiften/FileTransfer/FileTransferTransporterFactory.o
  CXX Swiften/FileTransfer/FileWriteBytestream.o
  CXX Swiften/FileTransfer/IBBReceiveSession.o
  CXX Swiften/FileTransfer/IBBReceiveTransportSession.o
building of '/nix/store/r4dllib0g5r2iw1nfyvznhrds621q3s7-swiften-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/r4dllib0g5r2iw1nfyvznhrds621q3s7-swiften-4.0.2.drv' failed
```
