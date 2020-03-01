From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.8.0 -> 0.12.0
Date: Sun, 01 Mar 2020 10:06:30 +0000
Message-ID: <81364.c593078536@nixpkgs.nixlore.dev>
In-Reply-To: <81364@nixpkgs.nixlore.dev>
References: <81364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81364#issuecomment-593078536
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

I was able to build this package using `nixpkgs-review pr 81364`, and run the binaries it produced.

```
[nix-shell:~/.cache/nixpkgs-review/pr-81364-3]$ wasmtime --version
wasmtime 0.12.0

[nix-shell:~/.cache/nixpkgs-review/pr-81364-3]$ wasmtime hello.wasm 
Hello, cruel world!
```

Other binaries (`wast`, `wasm2obj`) run too, although I don't know how to check if they are functional or not.
