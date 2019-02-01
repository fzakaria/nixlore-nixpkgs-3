From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: support overriding experimental targets
Date: Fri, 01 Feb 2019 01:51:14 +0000
Message-ID: <54995.c459576150@nixpkgs.nixlore.dev>
In-Reply-To: <54995@nixpkgs.nixlore.dev>
References: <54995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54995#issuecomment-459576150
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question: is there currently a good way to interact with these arguments?

Not really, building the additional targets has the problems you describe.

If the direction where you're going is to build LLVM with all targets, then I'm happy with RISCV added alongside WebAssembly instead of this patch.
