From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: patch configure after the autoreconf phase, not before it
Date: Sun, 16 Feb 2020 23:45:49 +0000
Message-ID: <80006.c586769622@nixpkgs.nixlore.dev>
In-Reply-To: <80006@nixpkgs.nixlore.dev>
References: <80006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80006#issuecomment-586769622
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > diff LGTM, but doesn't fix your use case
> 
> @jonringer What did you refer to here?
> 
> This PR fixes the issue for me, see [#79863 (comment)](https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-586734305)

oh, i saw the pkgsMusl.libffi failure for aarch64, but he was referencing x86_64 musl build
