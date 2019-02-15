From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Fri, 15 Feb 2019 03:35:38 +0000
Message-ID: <55750.c463893950@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#issuecomment-463893950
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the built binaries aren't actually working! I get it to hang on the qemu-user emulator.

@GrahamcOfBorg build tests.cross.hello.aarch64-multiplatform-musl
