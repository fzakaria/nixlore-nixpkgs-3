From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnice: 0.1.14 -> 0.1.15
Date: Sat, 12 Jan 2019 19:34:18 +0000
Message-ID: <53293.c453775033@nixpkgs.nixlore.dev>
In-Reply-To: <53293@nixpkgs.nixlore.dev>
References: <53293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53293#issuecomment-453775033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, I built libnice 67 times until I got:

```
Ok:                   37
Expected Fail:         0
Fail:                  1
Unexpected Pass:       0
Skipped:               0
Timeout:               0


The output from the failed tests:

27/38 test-dribble                            FAIL     0.37 s (killed by signal 11 SIGSEGV)

--- command ---
BUILT_WITH_MESON='1' /build/libnice-0.1.15/build/tests/nice-test-dribble
-------
```
