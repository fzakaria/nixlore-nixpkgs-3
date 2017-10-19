From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Thu, 19 Oct 2017 09:54:21 +0000
Message-ID: <30399.c337859019@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337859019
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be better as a wiki article. By putting it in the manual, we're elevating it to something like a best current practice, and I don't think there is a consensus on that. Also, it seems strange to me to distribute non-trivial bits of source code *via* the manual for users to cut & paste verbatim.

BTW, @peti's example in https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337631492 can be changed to use `builtins.fetchurl`to fetch from GitHub, or (in Nix 1.12) use `builtins.fetchgit`. That removes the dependency on `<nixpkgs>`.
