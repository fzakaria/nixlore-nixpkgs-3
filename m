From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicity: enable tests
Date: Sun, 05 May 2019 14:33:27 +0000
Message-ID: <60956.c489432019@nixpkgs.nixlore.dev>
In-Reply-To: <60956@nixpkgs.nixlore.dev>
References: <60956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60956#issuecomment-489432019
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing for me locally
```shell
FAILED (failures=21, errors=127, skipped=4)
Test failed: <unittest.runner.TextTestResult run=418 errors=127 failures=21>
```
Let's try
@GrahamcOfBorg build duplicity
