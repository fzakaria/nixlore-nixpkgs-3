From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 05:27:01 +0000
Message-ID: <5246.c66951399@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66951399
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My idea of multi instances is to have multiple instances of the service :P Instead of e.g. one nginx httpd, you can define multiple nginx httpd using different versions for example. E.g. pgsql 9.3 and pgsql 9.4.
> 
> But forget that, it's not tied to this PR, I'm going to do that separately.

It is a very nice feature, and this PR is just small enough to try to
spec in some sane behaviour for multiple instances from the very 
beginning.

But I guess it is OK if it is clear how to add this when/if this is
merged. Of course, after the merge it is a good idea to collect such
improvements (I guess multiple instances is not the only one) for some
time before actually converting any significant amount of code to the
new style.
