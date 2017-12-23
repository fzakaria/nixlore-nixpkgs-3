From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Sat, 23 Dec 2017 13:59:58 +0000
Message-ID: <31668.c353727567@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-353727567
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For instance, I think the package arguments/options should be lispified too.

This is not the currently used convention. This pull request is more or less an unopinionated description of the currently used convention. And if one wants to change the convention itself, that should probably be separate from this pull request.

I admit I was wrong too, in my previous comment. I now also think that using dashed names for almost all attribute names except where it makes sense not to do so is a good idea, that our suffixes should be in camel case, like they currently are, and that camel case for options is nice and makes it easy to distinguish options from derivations.
