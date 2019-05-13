From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc: Check if forcing LLVM for musl builds is still necessary
Date: Mon, 13 May 2019 13:53:40 +0000
Message-ID: <61262.c491831716@nixpkgs.nixlore.dev>
In-Reply-To: <61262@nixpkgs.nixlore.dev>
References: <61262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61262#issuecomment-491831716
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resolution in https://github.com/NixOS/nixpkgs/commit/8a526589182e37c3bb66b637f1b8208ca901ff83 seems to be that if the flavour is set to `perf-cross-ncg`, it's not necessary.

Nice!
