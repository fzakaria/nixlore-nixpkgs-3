From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP KDE5: fix breakage due to set -u changes
Date: Sun, 24 Nov 2019 13:01:21 +0000
Message-ID: <73756.c557886290@nixpkgs.nixlore.dev>
In-Reply-To: <73756@nixpkgs.nixlore.dev>
References: <73756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73756#issuecomment-557886290
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having problems with kwin like
```
building '/nix/store/svr5q5q3i7ja9wv0d23brbs2bdcp092c-kwin-5.16.5.drv'...
/nix/store/mq2hcss5fc5g3127z22abpy0a3lk9zk0-breeze-qt5-5.16.5-dev/nix-support/setup-hook: line 5: propagatedUserEnvPkgs: unbound variable
builder for '/nix/store/svr5q5q3i7ja9wv0d23brbs2bdcp092c-kwin-5.16.5.drv' failed with exit code 1
error: build of '/nix/store/svr5q5q3i7ja9wv0d23brbs2bdcp092c-kwin-5.16.5.drv' failed
```

currently blocking the channel.
