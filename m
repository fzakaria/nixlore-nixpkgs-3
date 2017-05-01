From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init -> 1.12.15
Date: Mon, 01 May 2017 19:10:29 +0000
Message-ID: <25396.c298405635@nixpkgs.nixlore.dev>
In-Reply-To: <25396@nixpkgs.nixlore.dev>
References: <25396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25396#issuecomment-298405635
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm building my version from source, and need this because I need to patch it for use with cregit - which uses a patch which has been a pull request since 2015:

https://github.com/rtyley/bfg-repo-cleaner/pull/83 

(a dependency for https://github.com/cregit/cregit)

So what should I do? Add as a private dependency for cregit, or replace the version in pkgs?
