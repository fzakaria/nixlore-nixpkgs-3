From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.111.3 -> 0.112.0
Date: Sun, 17 Nov 2019 08:35:40 +0000
Message-ID: <73541.r318007253@nixpkgs.nixlore.dev>
In-Reply-To: <73541@nixpkgs.nixlore.dev>
References: <73541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73541#pullrequestreview-318007253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My build failed with:

```
  ocamlfind: [WARNING] Package `threads': Linking problems may arise because of the missing -thread or -vmthread switch
  File "hack/heap/sharedMem.ml", line 1199, characters 21-55:
  Error: This expression should not be a function, the expected type is
  'a Hh_core.List.t
  Command exited with code 2.
  Compilation unsuccessful after building 181 targets (0 cached) in 00:00:27.
  make: *** [Makefile:290: build-flow] Error 10
```
