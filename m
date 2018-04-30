From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Mon, 30 Apr 2018 14:51:58 +0000
Message-ID: <39616.c385422563@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-385422563
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results for the moment:
```
92% tests passed, 9 tests failed out of 108

Total Test time (real) =  23.44 sec

The following tests FAILED:
         61 - test-gnc-timezone (Failed)
         70 - test-load-c (Failed)
         71 - test-modsysver (Failed)
         72 - test-incompatdep (Failed)
         73 - test-agedver (Failed)
         77 - test-gnc-module-swigged-c (Failed)
         78 - test-gnc-module-load-deps (Failed)
         80 - test-gnc-module-scm-module (Failed)
         81 - test-gnc-module-scm-multi (Failed)
```
