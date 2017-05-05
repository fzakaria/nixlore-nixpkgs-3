From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git-flow missing runtime dependencies git and getopt
Date: Fri, 05 May 2017 06:33:09 +0000
Message-ID: <25487.c299392961@nixpkgs.nixlore.dev>
In-Reply-To: <25487@nixpkgs.nixlore.dev>
References: <25487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25487#issuecomment-299392961
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Edit: Ignore this and see the next comment instead.*

I guess `getopt` dependency can be fixed by wrapping all necessary executables in `$out/bin` similarly as only `$out/bin/git-flow` is currently wrapped. I can do that if that is the correct way.

But I don't know how to fix `git` dependency.
