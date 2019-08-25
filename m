From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for `js-unknown-ghcjs` -- for 19.03
Date: Sun, 25 Aug 2019 05:22:42 +0000
Message-ID: <67359.c524601551@nixpkgs.nixlore.dev>
In-Reply-To: <67359@nixpkgs.nixlore.dev>
References: <67359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67359#issuecomment-524601551
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, morally I think `js-unknown-ghcjs` is the most correct. @luite is experimenting with the emscripten toolchain for c parts in libraries. Now we could reach for `js-ghcjs-emscripten` I believe. @luite made the argument that `js` is not a wildly accepted architecture in autotools and `asmjs` is.

When choosing between `wasm32/wasm` and `asmjs`, i believe we are closer to `asmjs` in spirit than to `wasm` :-/

I’ll have to experiment a bit more with more complex libraries today to get a better understanding of the benefits of each triple.

I welcome any ideas!
