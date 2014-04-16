From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 17:00:01 +0000
Message-ID: <2021.c40624207@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40624207
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it might be better to be precise with our wording. Here with “flavour” I was referring to presets.
Actually, “flavour” is any possible assignment of configuration options. some flavours are chosen to be prebuilt, those probably should be called “presets”.
So in my previous comment you should read “there is no need to build every package preset with every library preset” and “you can build any flavour which will, probably, trigger a build of a custom flavour of a library”.
