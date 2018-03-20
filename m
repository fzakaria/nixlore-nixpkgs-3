From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Tue, 20 Mar 2018 13:32:32 +0000
Message-ID: <37291.c374598545@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291#issuecomment-374598545
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight my first comment about wasm-cross was a link. https://github.com/WebGHC/wasm-cross.

> in general, don't underestimate the amount of work emscripten does behind the scenes

I don't. And this is exactly why it's terrible. C toolchains should not have so much work to do. wasm-cross certainly doesn't.
