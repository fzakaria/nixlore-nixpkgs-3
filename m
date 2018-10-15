From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: add as temporary alias to proglodyte-wasm
Date: Mon, 15 Oct 2018 01:43:58 +0000
Message-ID: <48444.c429683897@nixpkgs.nixlore.dev>
In-Reply-To: <48444@nixpkgs.nixlore.dev>
References: <48444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48444#issuecomment-429683897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48444&attempt_id=8c248163-f60e-4d39-9dc1-e5e4592f0662)

Attempted: wasm

Partial log (click to expand)
```
these paths will be fetched (18.25 MiB download, 95.39 MiB unpacked):
  /nix/store/2v3whmcll5hiffwxdjbf68i9vamq6y9y-wasm-0.0.1
  /nix/store/9r816i9apd5f0aqj5mbqcwqmm89c2p1v-icu4c-58.2
  /nix/store/fyd0fji91l1j8lxw6rla7vh7fyp9gvqp-v8-5.4.232
  /nix/store/fzdlk99zl4cnjip2zvxc1r5khycs09h4-sexpr_wasm_prototype
copying path '/nix/store/fzdlk99zl4cnjip2zvxc1r5khycs09h4-sexpr_wasm_prototype' from 'https://cache.nixos.org'...
copying path '/nix/store/9r816i9apd5f0aqj5mbqcwqmm89c2p1v-icu4c-58.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fyd0fji91l1j8lxw6rla7vh7fyp9gvqp-v8-5.4.232' from 'https://cache.nixos.org'...
copying path '/nix/store/2v3whmcll5hiffwxdjbf68i9vamq6y9y-wasm-0.0.1' from 'https://cache.nixos.org'...
/nix/store/2v3whmcll5hiffwxdjbf68i9vamq6y9y-wasm-0.0.1
```
