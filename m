From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Mon, 27 Jul 2015 17:12:33 +0000
Message-ID: <8989.c125275703@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-125275703
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's something you should take up with the polkit maintainers.

But note that only root can specify such rules, so I don't really see the (security) problem.
