From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 21 Aug 2020 22:09:52 +0000
Message-ID: <87828.c678537044@nixpkgs.nixlore.dev>
In-Reply-To: <87828@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#issuecomment-678537044
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first commit introduces a patch to make the server compile using GCC which is deleted again in the second commit. It seems reasonable to me to keep it in the history in case we have to switch back or someone wants to build with GCC for some other reason.

I guess that could be useful in cases with `git bisect`
