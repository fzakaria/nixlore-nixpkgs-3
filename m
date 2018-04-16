From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix aarch64 by disabling two doc tests
Date: Mon, 16 Apr 2018 11:41:54 +0000
Message-ID: <38999.c381570783@nixpkgs.nixlore.dev>
In-Reply-To: <38999@nixpkgs.nixlore.dev>
References: <38999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38999#issuecomment-381570783
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not those two specific tests, just intermittent failures. You see the same LLVM error in https://nix-cache.s3.amazonaws.com/log/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv as well.
