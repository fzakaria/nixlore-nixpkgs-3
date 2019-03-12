From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Tue, 12 Mar 2019 12:39:58 +0000
Message-ID: <56720.c471983349@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-471983349
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I'll see what I can do this evening for the MySQL part, which you then can integrate here as well (don't have much experience with postgresql). At the time of writing `ensurePermissions`, I just didn't knew any better.

:+1: for bringing this to postgresql too, the amount of code to create postgresql databases splattered all over different services is indeed painstaking to see.
