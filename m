From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Fri, 02 Feb 2018 09:07:13 +0000
Message-ID: <34493.c362527928@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#issuecomment-362527928
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please specify the appropriate `checkPhase`, e.g. `python -m unittest discover --pattern='*_tests.py'`.
If the tests don't work (e.g. because they need network access) specify `doCheck = false` and write a comment with the reason.
