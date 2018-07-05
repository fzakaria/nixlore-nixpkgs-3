From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: failure to build
Date: Thu, 05 Jul 2018 22:05:15 +0000
Message-ID: <42660.c402866505@nixpkgs.nixlore.dev>
In-Reply-To: <42660@nixpkgs.nixlore.dev>
References: <42660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42660#issuecomment-402866505
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not the critical part of the log. If you want the full log you can do:

```
nix log /nix/store/wdy69i1ag6r62vmyjb1xc57x2mpvbvqc-sysdig-0.21.0.drv
```
