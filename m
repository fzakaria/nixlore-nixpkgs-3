From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.25.0 -> 1.26.2
Date: Mon, 04 Jun 2018 20:14:20 +0000
Message-ID: <40356.c394483763@nixpkgs.nixlore.dev>
In-Reply-To: <40356@nixpkgs.nixlore.dev>
References: <40356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40356#issuecomment-394483763
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 That snippet fails like this, I'm going to assume it's fine to disable the doctest.

```
error[E0463]: can't find crate for `std`
 --> foo.rs:7:1
  |
7 | extern crate stdsimd as std;
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ can't find crate

error: aborting due to previous error
```
