From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Wed, 17 May 2017 13:42:20 +0000
Message-ID: <25763.c302093853@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-302093853
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So basically it would break everything unless we did #23018 as well.

Oh well, that sounds like a harder issue to tackle.

Then I guess we should patch python (and maybe afterwards upstream a configure option to pass in the path to `ld` or a general path to where it shall look for such binaries).

Does everybody agree with this?
