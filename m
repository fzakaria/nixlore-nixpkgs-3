From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Asterisk telephony server
Date: Thu, 16 Apr 2015 23:01:58 +0000
Message-ID: <7417.c93858638@nixpkgs.nixlore.dev>
In-Reply-To: <7417@nixpkgs.nixlore.dev>
References: <7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7417#issuecomment-93858638
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I submitted the pull request a bit early to force myself to write the module documentation... that psychology seems to have worked, because I just pushed it.

I'm pretty happy with this module. The hello world example in the module documentation is the shortest real example I could come up with, and it works with my smartphone. I have been using this module to do rudimentary conferencing for about two weeks now.

I hope those options cover 99% of asterisk use cases. Asterisk is pretty flexible with regards to configuration, and it's all done by those .conf files.

I'm not so sure about /var, so I don't touch it after creating the /var directories. In the future an upgrade mechanism might be needed.

There's a "FIXME" in there for the additional arguments. I don't know enough bash-fu to account for whitespace there, but I could find several other modules that don't account for it either.
