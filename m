From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Don't run tests when cross-compiling
Date: Sat, 28 Oct 2017 19:55:08 +0000
Message-ID: <30883.c340215793@nixpkgs.nixlore.dev>
In-Reply-To: <30883@nixpkgs.nixlore.dev>
References: <30883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30883#issuecomment-340215793
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orivej Desh <notifications@github.com> writes:

> Are there any packages whose check phase works during cross compilation?
>
While I can't say "no" with certainty, I would expect they would be the
exception, not the rule.

Another option here would be to unconditionally disable tests when
cross-compiling. However, this seems unappealingly ad-hoc and one of
those things that you will some day come to regret.
