From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyx: init at 2.0.4
Date: Sat, 07 Jul 2018 13:02:29 +0000
Message-ID: <43139.c403214291@nixpkgs.nixlore.dev>
In-Reply-To: <43139@nixpkgs.nixlore.dev>
References: <43139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43139#issuecomment-403214291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

You can try to add something like
```
checkPhase = ''
  ./run_tests.py
'';
```

If you don't get the tests to work, please set `doCheck = false` and add a comment why.
