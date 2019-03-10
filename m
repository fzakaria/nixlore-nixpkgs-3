From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attr-2.4.48 causes various breakage due to deprecrated attr/xattr.h
Date: Sun, 10 Mar 2019 20:36:39 +0000
Message-ID: <53716.c471341734@nixpkgs.nixlore.dev>
In-Reply-To: <53716@nixpkgs.nixlore.dev>
References: <53716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53716#issuecomment-471341734
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created PRs to fix the remaining packages ima-evm-utils, haskellPackages.xattr, xfstests. Once they are merged all packages from the issue description should be fixed.
