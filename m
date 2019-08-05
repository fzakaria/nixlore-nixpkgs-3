From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 6.1.3 -> 6.1.4
Date: Mon, 05 Aug 2019 12:44:36 +0000
Message-ID: <66030.r270741838@nixpkgs.nixlore.dev>
In-Reply-To: <66030@nixpkgs.nixlore.dev>
References: <66030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66030#pullrequestreview-270741838
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the contribution!

* * *

Hm,

~~Not sure what's going on. Maybe upstream changed their tarball since you made the change?~~

```
hash mismatch in fixed-output derivation '/nix/store/lzsmrghhkr9f7pvkk9m67grprz1pya7n-dbeaver-ce-6.1.4-linux.gtk.x86_64.tar.gz':
  wanted: sha256:1l4skcannbzddhm773dm3hwv3a7b3xy569gydcfczgdlgzgmlfjq
  got:    sha256:0qhnw1s5s13k2ykqacm93wmd3zr4z2g9y7rvfb19hmwvr6i99wwm
cannot build derivation '/nix/store/9yxqmmpdsq4lh87dfvmw0a8ii0d77vkg-dbeaver-ce-6.1.4.drv': 1 dependencies couldn't be built
```
