From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Tue, 20 Mar 2018 00:59:05 +0000
Message-ID: <37291.c374436284@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291#issuecomment-374436284
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight [wasm-cross](https://github.com/WebGHC/wasm-cross) builds C packages with LLVM + musl. It's not perfect but it's much more in line with a proper cross toolchain and works more easily with nixpkgs. EDIT: I would love to steal Emscripten's libc implementation, but that proved rather difficult last time I tried.
