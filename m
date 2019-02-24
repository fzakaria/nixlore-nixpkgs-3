From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luakit: add HTTPS support
Date: Sun, 24 Feb 2019 20:36:26 +0000
Message-ID: <52865.c466814427@nixpkgs.nixlore.dev>
In-Reply-To: <52865@nixpkgs.nixlore.dev>
References: <52865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52865#issuecomment-466814427
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stupid question is that in the unstable branch?

I added that but did not help so far:

```
    (let newpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz) {};
    in
      newpkgs.luakit
    )
```
