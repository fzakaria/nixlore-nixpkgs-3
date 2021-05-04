From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Tue, 04 May 2021 14:21:14 +0000
Message-ID: <72964.c831980562@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-831980562
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't conflate formatters and linters. I don't think anyone has a problem with a python linter. It's the formatter that does more harm than good in this case.

Oh, I think you probably misread my general opinion as a conflation. That was not the intended message, I'm sorry.

The intended message was: if we do linting, then we probably should _care_ to do it in a comparable UX way as people are accustomed to. That does not mean we must do it, but we should at least _care_ for that aspect.

I think the current situation does not reflect very much of a _care_ for modern UX considerations.
