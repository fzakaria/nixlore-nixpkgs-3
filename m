From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.1.0 -> 20190521
Date: Mon, 30 Sep 2019 13:43:27 +0000
Message-ID: <62953.c536566917@nixpkgs.nixlore.dev>
In-Reply-To: <62953@nixpkgs.nixlore.dev>
References: <62953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62953#issuecomment-536566917
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest `wasmtime` `master` has fixed this:
```
error: failed to process main module `_out/issue36.wasm`
    caused by: Instantiation error: Trap occurred while invoking start function: wasm trap: unreachable, source location: @2eb9
```
I will see if I upgrade nixpkgs and maybe provide a patch.
