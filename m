From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Mon, 12 Feb 2018 23:03:12 +0000
Message-ID: <34558.c365093448@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-365093448
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Honestly I think Sphinx would be the best option with a custom domain (link up top) which would add Nix support to it. [Additionally, the inbuilt sphinx.Napoleon extension supports a docstring style similar to what we already have in-tree](http://www.sphinx-doc.org/en/stable/ext/napoleon.html#google-vs-numpy). Doxygen requires too much hacking to work reliably and its Docbook output requires quite a bit of massaging to embed in the manual.

Thoughts?
