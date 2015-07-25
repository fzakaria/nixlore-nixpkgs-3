From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation on valid symbol/variable names
Date: Sat, 25 Jul 2015 13:53:17 +0000
Message-ID: <8983.c124848781@nixpkgs.nixlore.dev>
In-Reply-To: <8983@nixpkgs.nixlore.dev>
References: <8983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8983#issuecomment-124848781
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is more of a nix issue than nixpkgs, but I'll leave it open

Right, it actually is.

> This could be split away into a section about identifier names, as I think the same rules should apply to let-bindings as well

Exactly this is why a formal specification is always of value. And then it’s easy to find bugs in the implementation, because it’s well defined what a bug _is_.
