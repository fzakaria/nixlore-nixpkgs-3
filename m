From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.junit-xml: init at 1.8
Date: Tue, 03 Sep 2019 19:36:56 +0000
Message-ID: <67730.c527607198@nixpkgs.nixlore.dev>
In-Reply-To: <67730@nixpkgs.nixlore.dev>
References: <67730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67730#issuecomment-527607198
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that a95fc80 has the [correct message format](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes). Should probably be `pythonPackages.junit-xml: init at 1.8`. Builds for me though.

Result of `nix-review pr 67730` [1](https://github.com/Mic92/nix-review)

  2 packages were built:
- python27Packages.junit-xml
  - python37Packages.junit-xml
