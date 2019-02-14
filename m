From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Thu, 14 Feb 2019 13:19:21 +0000
Message-ID: <53672.c463623784@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463623784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize connection to this issue at that time; I agree we would better somehow fix all the kernel versions fast.  It might be safer to revert the kernel commit that caused this for now;  I'm not sure how much review the patch has got so far.  _Right now I can't promise to work on any of this._
