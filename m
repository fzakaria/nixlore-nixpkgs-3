From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: Check if forcing LLVM for musl builds is still necessary
Date: Sat, 11 May 2019 03:11:26 +0000
Message-ID: <61262.c491474634@nixpkgs.nixlore.dev>
In-Reply-To: <61262@nixpkgs.nixlore.dev>
References: <61262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61262#issuecomment-491474634
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is still running, but for `ghc864` and `ghc865` it doesn't seem to complain about LLVM problems with musl at least during the early stages of the build (e.g. not during `configure`).
