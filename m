From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: 0.16 -> 2.0.1
Date: Wed, 26 Apr 2017 16:12:42 +0000
Message-ID: <25171.c297462337@nixpkgs.nixlore.dev>
In-Reply-To: <25171@nixpkgs.nixlore.dev>
References: <25171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25171#issuecomment-297462337
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin `libidn` is, but `libidn2` is not.

From travis log:

```
[…]
=== Reviewing PR 25171 : libidn2: 0.16 -> 2.0.1
==> Creating nixpkgs repo in /home/travis/.nox/nixpkgs
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /run/user/1000/nox-review-8dfm4d7m: argus asterisk riak-cs libidn2 kiwix stanchion rkt debootstrap asterisk-lts wgetpaste pcsctools wget vogl playonlinux fwknop abcde gitAndTools.git-annex znapzend
these derivations will be built:
[…]
```
