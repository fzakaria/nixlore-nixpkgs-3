From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{7,8}.compiler-rt: update crtbegin-and-end.patch
Date: Wed, 20 Mar 2019 19:41:49 +0000
Message-ID: <57980.c474998637@nixpkgs.nixlore.dev>
In-Reply-To: <57980@nixpkgs.nixlore.dev>
References: <57980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57980#issuecomment-474998637
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try using the upstream patch from here: https://reviews.llvm.org/D28791

The PR was updated to use stdint.h instead of inttypes.h which was the only difference
