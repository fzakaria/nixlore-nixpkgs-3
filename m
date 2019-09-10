From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: don't break if `builtins.trace` is used in `<nixos-config>`
Date: Tue, 10 Sep 2019 10:30:28 +0000
Message-ID: <68121.c529875089@nixpkgs.nixlore.dev>
In-Reply-To: <68121@nixpkgs.nixlore.dev>
References: <68121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68121#issuecomment-529875089
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favour of cherry-picking this (as is, no major refactoring with changing stderr and such) to 19.09 so that the bug is fixed, but not putting it in master, given the wonderful rewrite that we should be able to merge soon :)
