From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pkgsEmscripten: emscripten package set using cross toolchain
Date: Wed, 17 Apr 2019 18:29:39 +0000
Message-ID: <59784.c484208569@nixpkgs.nixlore.dev>
In-Reply-To: <59784@nixpkgs.nixlore.dev>
References: <59784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59784#issuecomment-484208569
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay. TBH I'd like everybody to use WASM/WASI, but I suppose it's nice to work with emscripten as it's more popular. emconfigure and emmake are mostly just a collection of hacks, so the likelihood of working with many packages out of the box is not great.
