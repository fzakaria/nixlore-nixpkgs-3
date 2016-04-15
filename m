From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transient test failures
Date: Fri, 15 Apr 2016 17:36:59 +0000
Message-ID: <14733.c210558975@nixpkgs.nixlore.dev>
In-Reply-To: <14733@nixpkgs.nixlore.dev>
References: <14733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14733#issuecomment-210558975
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at similar failure for `nixos.tests.printing.x86_64-linux` in: http://hydra.nixos.org/build/34566747/log#line-1022

```
error: unit ‘cups.service’ is inactive and there are no pending jobs
unit ‘cups.service’ is inactive and there are no pending jobs
```
