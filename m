From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Thu, 24 Sep 2015 14:52:22 +0000
Message-ID: <9869.c142952708@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-142952708
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The heuristic is pointer equality: https://github.com/NixOS/nix/blob/master/src/libexpr/get-drvs.cc#L193
It should probably use drvPath too.
