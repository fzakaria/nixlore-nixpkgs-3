From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Thu, 30 Jul 2015 15:34:20 +0000
Message-ID: <8819.c126372087@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-126372087
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.popcorntime.io/popcorntime/desktop.git (with leaveDotGit=1) has a new hash now :-(

```
output path ‘/nix/store/7w6qkls7d32lr053yxwkg3lwa7z8r9am-desktop’ should have r:sha256 hash ‘0n12i4ra64r2p0n7v6wgsxf533v7m743ibj071rkildr647bhmz9’, instead has ‘0301bvx6wp7gwbj29xkb67fs3drv6w7zxmvkdrqn7cqhwjwif71f’
```

Would building without leaveDotGit be a good idea?
