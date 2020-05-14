From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Thu, 14 May 2020 15:55:10 +0000
Message-ID: <83630.c628726755@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-628726755
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these tests are called in the release tarball: 

https://github.com/NixOS/nixpkgs/blob/7af4f066881fabddc31c41cc0194a87c3aaa02fe/pkgs/top-level/release.nix#L87-L125

I don’t think your test it’s currently called anywhere, so the test should not increase the number of reverse dependencies it invalidates
