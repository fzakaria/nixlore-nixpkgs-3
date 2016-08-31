From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python plover fix
Date: Wed, 31 Aug 2016 21:57:04 +0000
Message-ID: <18045.c243915404@nixpkgs.nixlore.dev>
In-Reply-To: <18045@nixpkgs.nixlore.dev>
References: <18045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18045#issuecomment-243915404
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your detailed reply (pushed updated code), I seen on the Google groups of plover that the next version is close, so I think I'll just make this not an update but a fix.

Mock is indeed a test dependency, so I see it should go into the buildInputs instead?

Also, the xlib update got merged in with #18044, should I open a new PR with the PyPi source?
