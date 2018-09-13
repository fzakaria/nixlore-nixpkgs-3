From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.6 -> 5.7.3, fix build
Date: Thu, 13 Sep 2018 00:13:04 +0000
Message-ID: <46589.c420839807@nixpkgs.nixlore.dev>
In-Reply-To: <46589@nixpkgs.nixlore.dev>
References: <46589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46589#issuecomment-420839807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46589&attempt_id=85a84f71-c1bf-4e01-aa96-a826aa168487)

Attempted: leo-editor

Partial log (click to expand)
```
  CMakeLists.txt:137 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-qtwebkit-5.212-alpha-01-26-2018.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/6cb8n4maf0cmcfl9m0rz1jg7w0krav07-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/xva5j9njvmzwk28pnp4sl6ls56pnwi6z-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c92xscys6nqg1vhpiar9x1xp4qpxgjgr-leo-editor-5.7.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c92xscys6nqg1vhpiar9x1xp4qpxgjgr-leo-editor-5.7.3.drv' failed
```
