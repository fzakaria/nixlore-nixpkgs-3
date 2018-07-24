From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove some more crossAttrs
Date: Tue, 24 Jul 2018 22:58:38 +0000
Message-ID: <44066.c407578622@nixpkgs.nixlore.dev>
In-Reply-To: <44066@nixpkgs.nixlore.dev>
References: <44066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44066#issuecomment-407578622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44066&attempt_id=c9ff4abb-dddf-4c30-b56d-78307d36b87d)

Attempted: curl, kmod, libxml2, newt, sharutils

Partial log (click to expand)
```
these paths will be fetched (0.24 MiB download, 1.37 MiB unpacked):
  /nix/store/834gppliwhn90aspxywl8zk71r8fa1hd-sharutils-4.15.2
copying path '/nix/store/834gppliwhn90aspxywl8zk71r8fa1hd-sharutils-4.15.2' from 'https://cache.nixos.org'...
/nix/store/ghbljn615xjslw8xp36j0yrxnhs7bhcn-curl-7.61.0-bin
/nix/store/k6pn35lzq6k5d6clzbkf2rkl08hfkr4b-kmod-25
/nix/store/ykxqvw7340aqvrj5vv71f845y1rb74z4-libxml2-2.9.8-bin
/nix/store/4vjgszyqr72z565dwnx6pzswy3cdqc92-newt-0.52.20
/nix/store/834gppliwhn90aspxywl8zk71r8fa1hd-sharutils-4.15.2
```
