From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: v0.0.1 -> v0.0.3
Date: Wed, 11 Mar 2020 19:46:58 +0000
Message-ID: <82285.r373072347@nixpkgs.nixlore.dev>
In-Reply-To: <82285@nixpkgs.nixlore.dev>
References: <82285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82285#pullrequestreview-373072347
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82285-1]$ ./results/cfdyndns/bin/cfdyndns --help
thread 'main' panicked at 'Environment Variable 'CLOUDFLARE_RECORDS' must be set!', src/libcore/option.rs:1188:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
```
if this is intended behavior, I guess that's fine
