From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multilib gcc fails to build
Date: Mon, 20 Jul 2015 09:34:50 +0000
Message-ID: <8706.c122825705@nixpkgs.nixlore.dev>
In-Reply-To: <8706@nixpkgs.nixlore.dev>
References: <8706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8706#issuecomment-122825705
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this problem is in master, and we're about to release soon. There are only a few packages depending on it, but still.

Thanks a lot for this idea (I've spent quite some time on this before I found this report). I looked into configure.ac now, and this message seems triggered during some autodetection if multilib status isn't specified. I think yours is the proper solution. I'll do some more testing.
