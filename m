From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: 0.25.3 -> 0.26
Date: Wed, 10 Jan 2018 12:37:35 +0000
Message-ID: <33680.r87820131@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680#pullrequestreview-87820131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
clang-4.0: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
ld: file not found: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
*** Error: Initial sanity checking of environment failed.  Please try
running configure in a clean environment, and if the problem persists,
report a bug.
builder for '/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv' failed with exit code 1
cannot build derivation '/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv', '/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv', '/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv' failed
```
