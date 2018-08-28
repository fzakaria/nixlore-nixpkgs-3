From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel graphics performance degraded after upgrade to kernel 4.14
Date: Tue, 28 Aug 2018 16:24:40 +0000
Message-ID: <31999.c416650903@nixpkgs.nixlore.dev>
In-Reply-To: <31999@nixpkgs.nixlore.dev>
References: <31999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31999#issuecomment-416650903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part seems relevant
> Note: This is a hand-crafted revert due to conflicts. If it fails to backport, please just try reverting the original commit directly. 

I presume it's about "backport a revert" vs. "revert a backport".
