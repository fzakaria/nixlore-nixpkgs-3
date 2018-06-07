From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Thu, 07 Jun 2018 23:44:46 +0000
Message-ID: <40356.c395600206@nixpkgs.nixlore.dev>
In-Reply-To: <40356@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#issuecomment-395600206
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc failed on x86_64-linux on Hydra (https://hydra.nixos.org/build/75678845):
```
thread '<unnamed>' panicked at 'output doesn't contain `RUN_TEST_NEW_ENV2=456`
…
test process::tests::test_inherit_env ... FAILED
…
test result: FAILED. 767 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out
```
