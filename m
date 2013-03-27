From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: modularize and enable more features
Date: Wed, 27 Mar 2013 15:02:55 +0000
Message-ID: <415.c15528487@nixpkgs.nixlore.dev>
In-Reply-To: <415@nixpkgs.nixlore.dev>
References: <415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415#issuecomment-15528487
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was brought up on IRQ too. IMO, IPython _is_ bells and whistles, so I don't really see the point in a minimal ipython. It would just be python with colors and readline support. And, AFAIK, you can have readline support in plain python.

To put it another way, IMO, ipython is "bells and whistles" on other distros, so new users (like me) get disappointed when ipython doesn't work on nixos the same way it does elsewhere. So I think at least the default should be the "full" version. 

Advanced users can install ipythonMinimal maybe?
