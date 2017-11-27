From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 27 Nov 2017 08:51:54 +0000
Message-ID: <29396.c347115460@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-347115460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious whether the last `LDEMULATION`-defining commit unbroke cross, so repurposed https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk . If not, I'll just give up on `--enable-targets=all` in binutils: it's less a panacea than I thought because the GNU Assembler doesn't become multi-target.

CC @bgamari
