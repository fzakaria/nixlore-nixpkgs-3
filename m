From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding (Haskell) packages repeatedly is surprising and non-modular
Date: Mon, 16 Oct 2017 20:12:36 +0000
Message-ID: <25887.c337023892@nixpkgs.nixlore.dev>
In-Reply-To: <25887@nixpkgs.nixlore.dev>
References: <25887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25887#issuecomment-337023892
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is every example in the documentation rewritable with `extend`? Since the introduction of overlays, this has only become more confusing, since an overlay in the `overrides` style will entirely nuke nixpkgs `packageOverrides`, as far as I can tell. If this is not the case with `extend`, it seems a better choice. Thoughts?
