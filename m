From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Fri, 10 Jan 2020 16:03:30 +0000
Message-ID: <77358.c573096029@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-573096029
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @curiousleo `tools` option is the list of the tools that will be built if `extended` option (which I linked above) is enabled.

Awesome, I missed that! I don't think the way the comments are phrased make this unambiguous. Okay, I'll see if I can get this to work using `--extended`.

> Clippy is using unstable compiler API and thus is not meant to be built separately (stable and beta compilers will throw an error about unstable features unless unsupported hack is applied). AFAIK Clippy releases are done manually.

Good to know. Thanks!
