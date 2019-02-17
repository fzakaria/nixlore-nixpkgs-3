From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk doesn't export symbol that is listed in GIR file
Date: Sun, 17 Feb 2019 20:31:23 +0000
Message-ID: <55692.c464505183@nixpkgs.nixlore.dev>
In-Reply-To: <55692@nixpkgs.nixlore.dev>
References: <55692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55692#issuecomment-464505183
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It affects gtk 3.24.3, 3.24.4 and 3.24.5 fwiw.
> 
> For anyone who wants a local fix on unstable, including the patch in just the `gtk3` passed to whatever `haskell-gi` components are used should probably do it. For instance, taffybar links correctly with just `gi-gdk` depending on a patched `gtk3`.

I haven't been able to construct an expression that does this; could you perhaps share your solution?
