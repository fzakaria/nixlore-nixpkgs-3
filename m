From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Mon, 30 Mar 2020 13:19:50 +0000
Message-ID: <83350.c605994185@nixpkgs.nixlore.dev>
In-Reply-To: <83350@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#issuecomment-605994185
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick note so that we don't forget about it: After this PR is merged we should also backport LLVM 10 to `20.03` as Chromium 83 (82 was cancelled) depends on it and will be released ~May 19, 2020 ([schedule](https://chromiumdash.appspot.com/schedule)).

And regarding `chromiumDev`: I fixed the build in the meantime, but it requires a1b4bfe34f8ed53b6e19dd6e7a70b7326e3e4646, which isn't in master yet (but feel free to ignore `chromiumDev`, I can test it again after the next update).
