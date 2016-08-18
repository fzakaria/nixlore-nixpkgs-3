From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Thu, 18 Aug 2016 15:20:27 +0000
Message-ID: <17749.c240757294@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240757294
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was interest expressed in this patch and we now don't break `PYTHONPATH` so I want to merge it. Before it, however, it would be nice to get a review of `magicalSedExpression` changes. Not the expression itself but rather the new inserted preamble -- in particular, is `import functools` acceptable?
