From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding configuration.nix to the Nix store
Date: Fri, 15 Nov 2013 23:05:27 +0000
Message-ID: <1223.c28610998@nixpkgs.nixlore.dev>
In-Reply-To: <1223@nixpkgs.nixlore.dev>
References: <1223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1223#issuecomment-28610998
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I didn't knew about this.

I wondered why option is false by default and stumbled upon this [mail](http://lists.science.uu.nl/pipermail/nix-dev/2010-April/004273.html). I can reproduce the issue described in the mail. As this issue seems to exist since three years: Does someone keeps track of it? At least I haven't seen it in the nix issues on github.

As I am not sure about the implications of this issue, do I have to expect problems if I enable this option?
