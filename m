From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 02:05:47 +0000
Message-ID: <47678.c443064420@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443064420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=4738aecf-499e-45db-b200-9dd8f7aee477)

Attempted: xcbuild

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.dtrace, darwin.libpthread

Partial log (click to expand)
```
Call Stack (most recent call first):
  CMakeLists.txt:10 (project)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/81dgz0fb5fl5v5ch9vp6vpv2qi2a7lrm-xcbuild-0.1.2-pre.drv' failed with exit code 1
cannot build derivation '/nix/store/gvg697aads0zzaw1plxq6w9bsn108yvg-xcodebuild-0.1.2-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gvg697aads0zzaw1plxq6w9bsn108yvg-xcodebuild-0.1.2-pre.drv' failed
```
