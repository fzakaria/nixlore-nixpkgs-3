From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Wed, 02 Apr 2014 13:46:45 +0000
Message-ID: <1840.c39331590@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39331590
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point, I think. My view was that grsecurity will still be "untested" (by Hydra), and can be easily broken, and people just have to count on it ATM. Those that care for grsecurity can fix some packages if they like, which is what that included grsecurity branch mainly does.

If you want to wait with those changes, I will create a branch that includes all except for the grsecurity changes. Still, I very much like the solution of having the same binaries for both (non-)grsecurity kernels.
