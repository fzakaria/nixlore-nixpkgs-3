From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An Emacs package cannot have more than 17 dependencies
Date: Mon, 23 Mar 2020 19:33:15 +0000
Message-ID: <83230.c602811473@nixpkgs.nixlore.dev>
In-Reply-To: <83230@nixpkgs.nixlore.dev>
References: <83230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83230#issuecomment-602811473
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is different. You use `emacsWithPackages`, whereas I try to define a Emacs Lisp package itself with its own dependencies. It is as if `magit` had 17+ dependencies and failed to build.
