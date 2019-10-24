From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 9.0.1 -> 9.0.2
Date: Thu, 24 Oct 2019 09:52:40 +0000
Message-ID: <71856.r306451973@nixpkgs.nixlore.dev>
In-Reply-To: <71856@nixpkgs.nixlore.dev>
References: <71856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71856#pullrequestreview-306451973
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No regressions:

Result of `nix-review pr 71856` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- python38Packages.pikepdf

  6 package were build:
- cups-filters
  - ocrmypdf
  - python37Packages.pikepdf
  - qpdf
  - splix
  - system-config-printer

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
