From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: disable zstd
Date: Mon, 22 Oct 2018 21:04:31 +0000
Message-ID: <48833.c431985624@nixpkgs.nixlore.dev>
In-Reply-To: <48833@nixpkgs.nixlore.dev>
References: <48833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48833#issuecomment-431985624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48833&attempt_id=68e06ed5-3846-4ad1-b891-44958319c7aa)

Attempted: arrow-cpp

Partial log (click to expand)
```
copying path '/nix/store/1ng4k8k9wf742798k3rlwg9wcaiwbzbg-thrift-0.11.0.tar.gz' from 'https://cache.nixos.org'...
/nix/store/29n15888jcw0siy31krv5cqm7s477c7g-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/29n15888jcw0siy31krv5cqm7s477c7g-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
copying path '/nix/store/pqhhjzi5hj2a7g43vaz8i73l6x5dnkqv-snappy-1.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/izffg5d0g0fmfj786f47fbjyrhac1s23-zope.event-4.0.3.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/6cil9vpj5d08dndz7yhl8gfw7gpy94ah-zope.interface-4.5.0.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/pv31mddhhcjvvxn7wq8a8sv7mzj4s2wf-double-conversion-3.1.1.drv'...
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
error (ignored): unable to fork: Resource temporarily unavailable
error: unable to fork: Resource temporarily unavailable
```
