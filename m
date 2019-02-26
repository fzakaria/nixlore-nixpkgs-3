From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Tue, 26 Feb 2019 15:23:10 +0000
Message-ID: <55750.c467481068@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-467481068
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build tests.cross.file-llvm.aarch64-multiplatform-musl tests.cross.file-llvm.armv7l-unknown-linux-gnueabihf tests.cross.file-llvm.musl64 tests.cross.file-llvm.armv7l-unknown-linux-gnueabihf tests.cross.file-llvm.musl64 tests.cross.file-llvm.armv7l-unknown-linux-gnueabihf tests.cross.file-llvm.mingwW64 tests.cross.file-llvm.musl-power
