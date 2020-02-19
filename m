From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.1.507 -> 1.10.1.510
Date: Wed, 19 Feb 2020 22:51:43 +0000
Message-ID: <80553.r361498168@nixpkgs.nixlore.dev>
In-Reply-To: <80553@nixpkgs.nixlore.dev>
References: <80553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80553#pullrequestreview-361498168
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, let's ship it ;)
```
/nix/store/34rd8kdckxpmvfwqbx0ayxdjyli22ll7-clojure-1.10.1.510
➜  nixpkgs git:(db4269a8949) result/bin/clojure                ~/nixpkgs
Clojure 1.10.1
user=> (println :a)
:a
nil
user=> (System/exit 0)
```

Reviewed-by: hlolli <hlolli@users.noreply.github.com>
