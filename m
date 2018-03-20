From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Tue, 20 Mar 2018 11:07:29 +0000
Message-ID: <37291.c374558658@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291#issuecomment-374558658
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco can't find wasm-cross in `nixpkgs`. so this is more of a vision than an actual thing we can do. so when you got something to look at, i'm eager to review it. 

in general, don't underestimate the amount of work emscripten does behind the scenes. i've spent at least 3 full weeks (nerd weeks, not employe weeks) in emscripten documentation and examples, talked to several developers while writing `fastxmllint.js` and `nix-instantiate.js`.

but i've not yet used `WASM` but instead `asm.js`.
