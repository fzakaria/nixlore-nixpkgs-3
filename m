From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-docx: init at 0.8.6
Date: Fri, 13 Apr 2018 08:47:05 +0000
Message-ID: <38722.c381068692@nixpkgs.nixlore.dev>
In-Reply-To: <38722@nixpkgs.nixlore.dev>
References: <38722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38722#issuecomment-381068692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please specify an appropriate `checkPhase`, e.g.
```
checkPhase = ''
  py.test
'';
```
