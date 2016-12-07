From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfe: 1.1.1 -> 1.2.1
Date: Wed, 07 Dec 2016 22:17:01 +0000
Message-ID: <20666.r11909046@nixpkgs.nixlore.dev>
In-Reply-To: <20666@nixpkgs.nixlore.dev>
References: <20666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20666#pullrequestreview-11909046
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Ran:
```
$ nox-review pr 20666
=== Reviewing PR 20666 : lfe: 1.1.1 -> 1.2.1
...
Finished in 0.349 seconds
80 tests, 0 failures
...
lrwxrwxrwx 1 gleber gleber 53 Dez  7 23:11 result -> /nix/store/81v2a81bz5bl4ar6j5wdfl7nawsym43q-lfe-1.2.1

$ /nix/store/81v2a81bz5bl4ar6j5wdfl7nawsym43q-lfe-1.2.1/bin/lfe          
Erlang/OTP 18 [erts-7.3.1.2] [source] [64-bit] [smp:4:4] [async-threads:10] [hipe] [kernel-poll:false]

   ..-~.~_~---..
  (      \\     )    |   A Lisp-2+ on the Erlang VM
  |`-.._/_\\_.-':    |   Type (help) for usage info.
  |         g |_ \   |
  |        n    | |  |   Docs: http://docs.lfe.io/
  |       a    / /   |   Source: http://github.com/rvirding/lfe
   \     l    |_/    |
    \   r     /      |   LFE v1.2.1 (abort with ^G)
     `-E___.-'

lfe> (* 2 19)
38
```

Reviewed-by: gleber <gleber@users.noreply.github.com>
