From: "martingms" <martingms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Wed, 14 Feb 2018 21:39:50 +0000
Message-ID: <34822.c365753724@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-365753724
X-GitHub-Login: martingms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is a patch upstream here: https://bugzilla.mozilla.org/show_bug.cgi?id=1430274
Enabling pulseaudio is not an option for me, so would love if this patch could be applied
