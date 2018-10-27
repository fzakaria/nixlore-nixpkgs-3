From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia 396 Drivers
Date: Sat, 27 Oct 2018 19:44:43 +0000
Message-ID: <44461.c433649834@nixpkgs.nixlore.dev>
In-Reply-To: <44461@nixpkgs.nixlore.dev>
References: <44461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44461#issuecomment-433649834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

18.09 default is on the 390.x branch.  According to [upstream web](https://www.nvidia.com/object/unix.html), that branch seems even supported as legacy, so I see no reason to switch the default on 18.09.  Maybe updating that `_beta` to it on 18.09, if you want.
