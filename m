From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.rasterio: 1.0.22 -> 1.0.23
Date: Thu, 23 May 2019 09:54:45 +0000
Message-ID: <61915.r241100790@nixpkgs.nixlore.dev>
In-Reply-To: <61915@nixpkgs.nixlore.dev>
References: <61915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61915#pullrequestreview-241100790
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails on py27:

Result of `nix-review pr 61915` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- python27Packages.rasterio

  1 package were build:
- python37Packages.rasterio

---
Test unittest.runner.TextTestResult fails because:
```
      from mock import MagicMock
  ImportError: No module named mock
```
