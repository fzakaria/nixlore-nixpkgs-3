From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Wed, 02 Apr 2014 12:37:23 +0000
Message-ID: <1840.c39324579@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39324579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, shall I merge that branch to master? Or is there a reason not to have those stdenv updates in 14.04? Some people are waiting for this for weeks, e.g. @lethalman's progress around GNOME-3.

We can agree later how to solve the GHC problem, as it probably won't be stdenv-changing -- either work around again by importing, or find some more permanent solution (be it on side of GHC expression or Hydra).
