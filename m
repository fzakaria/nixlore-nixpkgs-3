From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 16:23:07 +0000
Message-ID: <3465.c54323190@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54323190
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we just set binutils' meta.platforms to not include Darwin?

Thought about that… Will help to find issues, but given some issues are
not trivial to fix, the PR I merged would give better experience in the
meantime. Probably platform restriction will be a good idea to set when
we have an illusion of a long-term stable solution with not necessary 
changes in near future.
