From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Newstyle setup vars
Date: Thu, 26 Oct 2017 22:19:40 +0000
Message-ID: <28448.c339817620@nixpkgs.nixlore.dev>
In-Reply-To: <28448@nixpkgs.nixlore.dev>
References: <28448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28448#issuecomment-339817620
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

John Ericson <notifications@github.com> writes:

> @bgamari says defining the `_FOR_BUILD` variants is in fact needed. So either we should merge this, or get rid of the old-style vars too.
>
For the record, I held off commenting here (and also have held off in
opening a PR for my pile of cross-compilation patches) as I'm not yet
entirely convinced that this is true. It's been a messy process and
currently I suspect something quite fundamental is wrong with the linker
configuration, so I suspect we should wait until I get a larger fraction of packages
building before moving ahead.
