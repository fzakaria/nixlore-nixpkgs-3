From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Thu, 18 Apr 2019 00:14:56 +0000
Message-ID: <56555.c484307838@nixpkgs.nixlore.dev>
In-Reply-To: <56555@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#issuecomment-484307838
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer It just occurred to me that `--rtlib` maybe should go in a `NIX_CFLAGS_LINK` file; it might be correct that it's ignored except for when linking via clang.
