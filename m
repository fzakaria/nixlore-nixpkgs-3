From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] Python package updates
Date: Sat, 03 Feb 2018 12:31:50 +0000
Message-ID: <34553.c362802905@nixpkgs.nixlore.dev>
In-Reply-To: <34553@nixpkgs.nixlore.dev>
References: <34553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34553#issuecomment-362802905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated typing: dotlambda/nixpkgs@fd753e1f107a58ce18c8827124417f2317482b41
I however had to disable tests for Python 3.6. I must say I can't really follow https://github.com/python/typing/pull/280 but typing should have any effect for Python 3.5 or later anyway.
Is there a way to add typing to `buildInputs` only for Python 3.4 and below? For example by making it `null` otherwise? This could however lead to unsatisfied requirements.
