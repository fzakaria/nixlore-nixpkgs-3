From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: too many subdirs included in load-path
Date: Fri, 15 Mar 2019 06:11:50 +0000
Message-ID: <57622.c473170818@nixpkgs.nixlore.dev>
In-Reply-To: <57622@nixpkgs.nixlore.dev>
References: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622#issuecomment-473170818
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I am trying to fix this, but I'm also having trouble reverting my changes. For some reason I just can't get rid of `subdirs.el`. It's really weird.

How did you install realgud on arch? Through `package.el`? If you install realgud using package.el on nix  it will probably work properly, since it will put realgud in your `.emacs.d` instead of in the `site-lisp` dir.
