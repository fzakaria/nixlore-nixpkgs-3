From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools can't build CentOS RPMs of current Nix for want of sufficiently recent GCC
Date: Wed, 20 Dec 2017 16:37:45 +0000
Message-ID: <32900.c353114199@nixpkgs.nixlore.dev>
In-Reply-To: <32900@nixpkgs.nixlore.dev>
References: <32900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32900#issuecomment-353114199
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: the glibc version in nixpkgs unstable/master doesn't support the old kernel versions that RHEL 6 are running, so after 17.09 dies there would be nothing left.  Still, it might be possible to [work around this easily](https://gist.github.com/grahamc/692b316d05b716c89e45a64b03844370), and I'm working on that ATM.
