From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Thu, 17 Nov 2016 14:20:57 +0000
Message-ID: <20461.c261258191@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261258191
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mesa doesn't seem to depend on llvm—Nix took one from the cache.

Mesa certainly depends on LLVM, but we have already been using 3.9 in mesa for a long time: https://github.com/NixOS/nixpkgs/blob/2326c8de4dd53a2829d40a7dbdf16f4dc0ebf6b6/pkgs/top-level/all-packages.nix#L8499
