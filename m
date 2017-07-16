From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 16 Jul 2017 18:29:01 +0000
Message-ID: <27427.c315627574@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-315627574
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Sorry! I've been unsure of exactly how much testing staging PRs are supposed to receive---exhaustive testing is easier without a mass rebuild of course, and rebuilding both stdenvs as I have been doing already takes a while.

In this specific case, I tried to grep for all instances of the changed files' names and audit them, but regrettably forgot that one. Part of the problem might have been that I originally I didn't intend to mess with `propagated-user-env-packages`, but then had to due to the the symlinking that occurs between it an the other.

----

I don't know Perl, but your change looks correct based on what is there before, and certainly the idea is right---hence my approval.
