From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.18 -> 1.19
Date: Mon, 06 Feb 2017 12:59:30 +0000
Message-ID: <22416.c277673290@nixpkgs.nixlore.dev>
In-Reply-To: <22416@nixpkgs.nixlore.dev>
References: <22416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22416#issuecomment-277673290
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't notice that `libpsl = null` part :-)

libidn2 won't be in closure typically, but it might be useful to some and its closure isn't too big.  (I guess IDNs are common e.g. in CJK countries.)
