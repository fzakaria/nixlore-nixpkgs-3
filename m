From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Mon, 14 Aug 2017 23:44:14 +0000
Message-ID: <28160.c322339488@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-322339488
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Examples for common use cases would be good. Kind of like. If I want to build on A, run on B, targeting C, how would I write a shell.nix/default.nix to do such a thing.

Ok, I'll keep that in mind.

> Cross system specifications basically. Currently I only learned about the format of crossSystem when looking into lib/systems/default.nix.

Did you see `lib/systems/examples.nix`? I think that's in the manual, but it could be emphasized more in conjunction with the above.

> Is the main issue right now just the parsing of this specification?

Well, the parser needs to understand it, not merely accept it. Based on the LLVM, understanding would be adding a new field in `thinggy.parsed`.
