From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pythonPackages: fix missing PyPI references
Date: Wed, 24 Apr 2019 09:41:00 +0000
Message-ID: <60147.c486147714@nixpkgs.nixlore.dev>
In-Reply-To: <60147@nixpkgs.nixlore.dev>
References: <60147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60147#issuecomment-486147714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pname`s should adhere to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names), e.g. `tl-eggdeps` instead of `tl.eggdeps`. If necessary, the PyPI `pname` can be specified inside `fetchPypi`.
> 
> Isn't dot valid according to the link you mentioned ? `This PEP references the concept of a "normalized" project name. As per PEP 426 the only valid characters in a name are the ASCII alphabet, ASCII numbers, ., -, and _`

No, the PEP states
> The name should be lowercased with all runs of the characters ., -, or _ replaced with a single - character.
