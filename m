From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdiplus: 5.6 -> 5.6.1
Date: Wed, 15 May 2019 15:34:14 +0000
Message-ID: <58294.c492706009@nixpkgs.nixlore.dev>
In-Reply-To: <58294@nixpkgs.nixlore.dev>
References: <58294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58294#issuecomment-492706009
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard my previous test I had an OOM killing my builder and I didn't notice.
I can build foundationdb locally

---
Result of `nix-review pr 58294` [1](https://github.com/Mic92/nix-review)

  6 package were build:
- foundationdb (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
  - foundationdb51 (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
  - python27Packages.foundationdb51 (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
  - python27Packages.foundationdb60 (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
  - python37Packages.foundationdb51 (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
  - python37Packages.foundationdb60 (dotnetPackages.Boogie ,dotnetPackages.Dafny ,dotnetPackages.NUnit2 ,foundationdb60 ,mono5 ,openraPackages.engines.release)
