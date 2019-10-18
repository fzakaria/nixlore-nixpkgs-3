From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.maxminddb: 1.4.1 -> 1.5.1
Date: Fri, 18 Oct 2019 15:13:20 +0000
Message-ID: <70742.r303958939@nixpkgs.nixlore.dev>
In-Reply-To: <70742@nixpkgs.nixlore.dev>
References: <70742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70742#pullrequestreview-303958939
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 70742` [1](https://github.com/Mic92/nix-review)

  2 package failed to build:
- python38Packages.geoip2
  - python38Packages.sopel

  9 package were build:
- python27Packages.geoip2
  - python27Packages.maxminddb
  - python27Packages.sopel
  - python37Packages.geoip2
  - python37Packages.maxminddb
  - python37Packages.sopel
  - python38Packages.maxminddb
  - stig
  - zeronet

---
Both Py38 failures are caused by docutils 0.14 failing to build with Py38
It will be solved when #71222 reaches master

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
