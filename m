From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pamqp: 2.1.0 -> 2.3.0
Date: Thu, 16 May 2019 15:37:54 +0000
Message-ID: <61382.c493119548@nixpkgs.nixlore.dev>
In-Reply-To: <61382@nixpkgs.nixlore.dev>
References: <61382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61382#issuecomment-493119548
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 61382` [1](https://github.com/Mic92/nix-review)

  4 package were build:
- python27Packages.pamqp
  - python27Packages.rabbitpy
  - python37Packages.pamqp
  - python37Packages.rabbitpy

---
It was already failing on Darwin before this bump
(because enchant fails -> pyenchant -> pylint -> pamqp)
