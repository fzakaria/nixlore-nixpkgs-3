From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++5 broken on master
Date: Mon, 01 Jun 2020 18:38:15 +0000
Message-ID: <41585.c637034695@nixpkgs.nixlore.dev>
In-Reply-To: <41585@nixpkgs.nixlore.dev>
References: <41585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41585#issuecomment-637034695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be building fine according to `hydra-check`:

```
$ hydra-check libstdcxx5
Build Status for nixpkgs.libstdcxx5.x86_64-linux on unstable
✔ libstdc++5-3.3.6 from 2020-05-29 - https://hydra.nixos.org/build/120808363
```

I'm closing as this issue is ancient and seems to be resolved mysteriously to me.
