From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptSSLeay: 0.72 -> 0.73_06
Date: Tue, 17 Mar 2020 15:09:26 +0000
Message-ID: <82644.r376126283@nixpkgs.nixlore.dev>
In-Reply-To: <82644@nixpkgs.nixlore.dev>
References: <82644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82644#pullrequestreview-376126283
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks reasonable but I'm no Perl nor crypto person. The rt build failure seems unrelated.

Result of `nixpkgs-review pr 82644` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- rt

  11 package built:
- debian-devscripts
  - ikiwiki
  - longview
  - perl528Packages.BytesRandomSecure
  - perl528Packages.CryptRandomSeed
  - perl528Packages.CryptRandomTESHA2
  - perl528Packages.CryptSSLeay
  - perl530Packages.BytesRandomSecure
  - perl530Packages.CryptRandomSeed
  - perl530Packages.CryptRandomTESHA2
  - perl530Packages.CryptSSLeay

Reviewed-by: mmilata <mmilata@users.noreply.github.com>
