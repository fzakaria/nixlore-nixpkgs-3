From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: fix youtube segfaults and certificate problems
Date: Fri, 22 Jan 2016 10:56:41 +0000
Message-ID: <12414.c173878350@nixpkgs.nixlore.dev>
In-Reply-To: <12414@nixpkgs.nixlore.dev>
References: <12414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12414#issuecomment-173878350
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately v0.5.0 had a quite annoying bug: Most config values didn't get validated, so there are various crashes if an user sets something wrong.

v0.5.1 was released in the meantime, so I'd really appreciate if @gebner or someone else could bump the version. Thanks!
