From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Thu, 12 Feb 2015 17:14:43 +0000
Message-ID: <6148.c74111087@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-74111087
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just want ghcjs, I think the dependency on gcc is spurious. Check hoogle for an unnecessary dependency on it?

> On Feb 12, 2015, at 11:40, Joseph Abrahamson notifications@github.com wrote:
> 
> Hm, well I'll patch it personally by just adding binutils I suppose. I think with this fix I'll get ghcjs and be able to ditch my experiments in js_of_ocaml, haha.
> 
> —
> Reply to this email directly or view it on GitHub.
