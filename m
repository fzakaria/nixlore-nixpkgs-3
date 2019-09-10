From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: don't break if `builtins.trace` is used in `<nixos-config>`
Date: Tue, 10 Sep 2019 09:57:24 +0000
Message-ID: <68121.c529863727@nixpkgs.nixlore.dev>
In-Reply-To: <68121@nixpkgs.nixlore.dev>
References: <68121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68121#issuecomment-529863727
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's handling special cases already, this "just" adds another one? *shrug*
Is it worth blocking a hotfix with "the whole thing needs a rewrite"? (or am I being too melodramatic?)

Effort should be transferred to the C++ issue for any significant work I think?

Edit: Oh wow I didn't notice that PR is so recent and seems to have momentum. C++ isn't my thing, but fingers crossed :D
