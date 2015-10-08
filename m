From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl-1.0.1p: can't apply darwin-arch.patch
Date: Thu, 08 Oct 2015 17:14:09 +0000
Message-ID: <10269.c146627648@nixpkgs.nixlore.dev>
In-Reply-To: <10269@nixpkgs.nixlore.dev>
References: <10269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10269#issuecomment-146627648
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on master or the current nix-unstable channel. In particular, I have a different hash for openssl.

```
% nix-build -A openssl # on master
/nix/store/2wj126i82xxf338vraygpz44fpr4mz89-openssl-1.0.1p
```

Can you give some more information about your configuration?
