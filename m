From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1495 -> 1532
Date: Wed, 01 Jun 2016 06:55:34 +0000
Message-ID: <15882.c222908802@nixpkgs.nixlore.dev>
In-Reply-To: <15882@nixpkgs.nixlore.dev>
References: <15882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15882#issuecomment-222908802
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis is giving:

```
building path(s) ‘/nix/store/aw25y51n56xzkzrbbzlwnfzpzhhf94b8-jwm-1532’
unpacking sources
unpacking source archive /nix/store/j0r6z1vfjyyc6cpd9mh8cisl8a0xbrxm-s1532.tar.gz
source root is jwm-s1532
setting SOURCE_DATE_EPOCH to timestamp 1464311893 of file jwm-s1532/xslt/jwm-2.3.xslt
patching sources
configuring
/nix/store/hj7s4cbk9gkmddsjijbi6bqywcplv52f-stdenv/setup: line 69: ./autogen.sh: Permission denied
builder for ‘/nix/store/kgsgd2i7jjpmx82ww927md0adk23yv1d-jwm-1532.drv’ failed with exit code 1
```

which would look like a real problem.
