From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Sun, 24 Apr 2016 13:38:05 +0000
Message-ID: <14900.c213956514@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-213956514
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joblib/joblib/blob/master/joblib/test/test_parallel.py#L714 and https://github.com/joblib/joblib/blob/master/joblib/test/test_testing.py#L23 are the failing test.

I'd patch out the tests to print out `sys.executable` value (or use `pdb`).
