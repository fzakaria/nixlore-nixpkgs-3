From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Wed, 24 Oct 2018 17:08:58 +0000
Message-ID: <40587.c432745592@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-432745592
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `carnix 0.8.9` still blows ups on certain repositories: https://nest.pijul.com/pmeunier/carnix/discussions/14

```
$ carnix -V
carnix 0.8.9

$ carnix generate-nix
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', libcore/option.rs:345:21
note: Run with `RUST_BACKTRACE=1` for a backtrace.
```
