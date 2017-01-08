From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Sun, 08 Jan 2017 09:56:29 +0000
Message-ID: <21742.c271141206@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-271141206
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aww that's a bummer :( I'm still on +1 for merging this iff it had the same issues before.

It's also worth checking if the codegen stuff without `enableParallelBuilding=true` gives us a speedup and keeps reproducibility. 

In any case we should add a comment to the derivation to mark it as non-reproducible.
