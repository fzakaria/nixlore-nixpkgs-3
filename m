From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XOrg crashing randomly
Date: Wed, 03 May 2017 10:48:53 +0000
Message-ID: <25476.c298878616@nixpkgs.nixlore.dev>
In-Reply-To: <25476@nixpkgs.nixlore.dev>
References: <25476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25476#issuecomment-298878616
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can try this update: https://lists.x.org/archives/xorg-announce/2017-April/002791.html &ndash; perhaps this point will help:
> vgaarb: add a the trailing NULL character on read(vgaarb_fd)
