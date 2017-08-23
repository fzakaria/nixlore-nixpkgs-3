From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where is the Cups Log FIle?
Date: Wed, 23 Aug 2017 17:37:34 +0000
Message-ID: <28440.c324408429@nixpkgs.nixlore.dev>
In-Reply-To: <28440@nixpkgs.nixlore.dev>
References: <28440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28440#issuecomment-324408429
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We helped @NWuensche get his brother printer setup. We setup a git repository for debugging which can be found here: https://github.com/NWuensche/brotherppd

To get it working, a number of `patchelf`, `substituteInPlace` and `wrapProgram`'s calls were needed to find the correct paths.

This is fine to be closed.
