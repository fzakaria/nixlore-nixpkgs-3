From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.09 edition
Date: Thu, 03 Oct 2019 08:54:34 +0000
Message-ID: <68361.c537853370@nixpkgs.nixlore.dev>
In-Reply-To: <68361@nixpkgs.nixlore.dev>
References: <68361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-537853370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why it happens, but the offending lines are
```
--- FAIL: TestGcSys (0.06s)
    gc_test.go:33: expected "OK\n", but got "using too much memory: 44978176 bytes\n"
FAIL
FAIL    runtime 21.763s
```
