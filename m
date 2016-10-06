From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackage.wai-cors: Disable cabal check
Date: Thu, 06 Oct 2016 09:44:43 +0000
Message-ID: <19277.c251915328@nixpkgs.nixlore.dev>
In-Reply-To: <19277@nixpkgs.nixlore.dev>
References: <19277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19277#issuecomment-251915328
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed due to:

```
Running 2 test suites...
Test suite phantomjs: RUNNING...
Missing PhantomJS exectuable: in order to run this test-suite PhantomJS must be availabe on the system
Test suite phantomjs: FAIL
Test suite logged to: dist/test/wai-cors-0.2.5-phantomjs.log
Test suite unit-tests: RUNNING...
Test suite unit-tests: PASS
Test suite logged to: dist/test/wai-cors-0.2.5-unit-tests.log
1 of 2 test suites (1 of 2 test cases) passed.
builder for ‘/nix/store/213ypjdrq78s7i6naxcnq0ijc2md698w-wai-cors-0.2.5.drv’ failed with exit code 1
```
