From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.persistent: 4.4.3 -> 4.5.0
Date: Thu, 23 May 2019 14:05:47 +0000
Message-ID: <61911.r241225436@nixpkgs.nixlore.dev>
In-Reply-To: <61911@nixpkgs.nixlore.dev>
References: <61911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61911#pullrequestreview-241225436
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Now with `cffi` being propagated I can build all reverse-deps:

Result of `nix-review pr 61911` [1](https://github.com/Mic92/nix-review)

  7 package were build:
- python27Packages.BTrees
  - python27Packages.persistent
  - python27Packages.zodb
  - python37Packages.BTrees
  - python37Packages.persistent
  - python37Packages.zodb
  - vulnix

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
