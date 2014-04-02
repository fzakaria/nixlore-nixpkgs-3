From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Wed, 02 Apr 2014 17:14:59 +0000
Message-ID: <1840.c39357306@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39357306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I recreated the branch atop current master, leaving out grsecurity, and pushed under the same name, so Hydra will re-build it (anyway, we merged x-updates in the meantime). _The original branch is still available on https://github.com/vcunat/nixpkgs/commits/p/stdenv-orig._
