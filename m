From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove some more crossAttrs
Date: Wed, 25 Jul 2018 01:29:57 +0000
Message-ID: <44066.c407603449@nixpkgs.nixlore.dev>
In-Reply-To: <44066@nixpkgs.nixlore.dev>
References: <44066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44066#issuecomment-407603449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44066&attempt_id=83e97a59-4968-488a-b780-35163b422bb2)

Attempted: curl, libxml2, sharutils

The following builds were skipped because they don't evaluate on x86_64-darwin: kmod, newt

Partial log (click to expand)
```


these paths will be fetched (0.28 MiB download, 1.47 MiB unpacked):
  /nix/store/5f41a0b7j8p68wnpm1lcba0mk1a9825g-sharutils-4.15.2
  /nix/store/ql8m0v44i00kyrrs64fv6slffcxqs6jj-curl-7.61.0-bin
copying path '/nix/store/ql8m0v44i00kyrrs64fv6slffcxqs6jj-curl-7.61.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5f41a0b7j8p68wnpm1lcba0mk1a9825g-sharutils-4.15.2' from 'https://cache.nixos.org'...
/nix/store/ql8m0v44i00kyrrs64fv6slffcxqs6jj-curl-7.61.0-bin
/nix/store/5wsv6yj86r8wfjaqivfq6xcb3vi9mmzz-libxml2-2.9.8-bin
/nix/store/5f41a0b7j8p68wnpm1lcba0mk1a9825g-sharutils-4.15.2
```
