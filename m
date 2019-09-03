From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Tue, 03 Sep 2019 19:17:42 +0000
Message-ID: <67760.c527600371@nixpkgs.nixlore.dev>
In-Reply-To: <67760@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#issuecomment-527600371
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'll probably need to make the 7225cff commit (where you add yourself as maintainer) to be the first commit and then squash the rest into a second commit.

Build works for me though.

Result of `nix-review pr 67760` [1](https://github.com/Mic92/nix-review)

  2 packages were built:
- python27Packages.opentracing
  - python37Packages.opentracing
