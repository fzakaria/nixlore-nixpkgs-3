From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwallet doesn't unlock on login
Date: Fri, 27 Sep 2019 17:36:40 +0000
Message-ID: <69632.c536032198@nixpkgs.nixlore.dev>
In-Reply-To: <69632@nixpkgs.nixlore.dev>
References: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632#issuecomment-536032198
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's the same as #68316, you should see a core for kwalletd like this:

```
$ coredumpctl
...
Thu 2019-09-26 13:42:07 EDT    2336  1000   100   6 missing   /nix/store/38w20yz66bzkmrw6l2ml8x0alj1mkzxq-kwallet-5.61.0-bin/bin/.kwalletd5-wrapped
...
```
