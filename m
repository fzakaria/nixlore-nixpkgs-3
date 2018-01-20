From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Sat, 20 Jan 2018 16:46:43 +0000
Message-ID: <34066.r90308321@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#pullrequestreview-90308321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
[backendopt:malloc] starting malloc removal
[backendopt:malloc] removed 23008 simple mallocs in total
[backendopt:mergeifblocks] starting to merge if blocks
[47bf2] translation-task}
[translation:info] inserting stack checks...
[47bf2] {translation-task
starting stackcheckinsertion_lltype
[rtyper] -=- specialized 0 more blocks -=-
building of ‘/nix/store/ydrsminz1q71mvkr1qdh9warkr2kv3dr-pypy3-5.10.1.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/ydrsminz1q71mvkr1qdh9warkr2kv3dr-pypy3-5.10.1.drv’ failed
```
