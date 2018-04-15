From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 12:34:50 +0000
Message-ID: <38957.c381403224@nixpkgs.nixlore.dev>
In-Reply-To: <38957@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#issuecomment-381403224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Can you try running the tests in https://github.com/bastienleonard/pysensors/tree/master/tests? Probably something like
```
checkPhase = ''
  ${python.interpreter} -m unittest discover
'';
```
