From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pitivi: 0.95 -> 0.96 (fixes startup error)
Date: Sun, 24 Jul 2016 10:44:45 +0000
Message-ID: <17228.c234770282@nixpkgs.nixlore.dev>
In-Reply-To: <17228@nixpkgs.nixlore.dev>
References: <17228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17228#issuecomment-234770282
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pitivi prints this on startup:
```
ERROR 12:43:38 proxymanager      <ProxyManager at 0x7fea268a5ee8> __init__: Not supporting any proxy formats! (../../../nix/store/2nyz111bdhadwwlh67cp2r7wy6dp71b5-pitivi-0.96/lib/pitivi/python/pitivi/utils/proxy.py:123)
```
We should probably do some more runtime tests before merging.
