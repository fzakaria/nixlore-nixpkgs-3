From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Tue, 01 Apr 2014 10:18:50 +0000
Message-ID: <1840.c39190209@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39190209
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, I've been running i686-builds of GHC on hydra.cryp.to without any problem. The OOM errors don't occur there, which is a strong indication IMHO that the reason for those failures lies _not_ with GHC but with the hydra.nixos.org build machines.
