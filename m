From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 module: refactor
Date: Wed, 16 Nov 2016 19:45:03 +0000
Message-ID: <20385.c261050730@nixpkgs.nixlore.dev>
In-Reply-To: <20385@nixpkgs.nixlore.dev>
References: <20385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-261050730
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Non-standard module code is bad for maintainance, and two modules in a single file force the modules to share the same meta information and can lead to maintainership issues, so it should be avoided.

I agree with you here.

> Note: This was not clearly stated in the description, but this PR is a cleanup in preparation to use extensible option types for window managers. (replacing every `windowManager.foo.enable` in favor of a single `enum` option shared between all the window manager modules)

Can you give an example of a typical configuration after this change?
