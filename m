From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyarrow: fix build
Date: Fri, 13 Sep 2019 21:42:34 +0000
Message-ID: <68693.c531400330@nixpkgs.nixlore.dev>
In-Reply-To: <68693@nixpkgs.nixlore.dev>
References: <68693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68693#issuecomment-531400330
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` WFM macos 10.13, only reverse dependency failing is `python37Packages.ibis-framework`. It seems like a troublesome package anyway.
