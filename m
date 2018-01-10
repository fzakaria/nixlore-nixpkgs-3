From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: 0.25.3 -> 0.26
Date: Wed, 10 Jan 2018 11:44:41 +0000
Message-ID: <33680.r87808268@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680#pullrequestreview-87808268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
0  0:00:04
  0:00:04
--:--:-
- 8924
k

cannot build derivation ‘/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/10xmmfr0z4jw34z7fhigi6zzagmyalz4-python3.6-python-notmuch-0.26.drv’, ‘/nix/store/33y1fi8p4bmzrb2j830nli25q41z405w-python2.7-python-notmuch-0.26.drv’, ‘/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv’ failed
```
