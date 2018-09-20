From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Thu, 20 Sep 2018 12:13:03 +0000
Message-ID: <46888.c423160360@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423160360
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err :/. No idea why that'd be happening, don't suppose that's a "add darwin.libatomic as buildInput" sort of thing? Wishful thinking :).

Rough that it happened at 98% hehe.

Don't mean to be useless but not sure what to suggest for that.
* Maybe disable clangd? :/
* Determine why libatomic isnt available (or why searched for if atomics are provided under a different lib name)?

I think compiler-rt has atomics, so maybe that's not being found or plumbed in properly...?

Thanks for giving it a go, sorry about the result!
