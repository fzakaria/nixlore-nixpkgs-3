From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Tue, 28 Jul 2015 22:33:56 +0000
Message-ID: <9020.c125771728@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-125771728
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this will need some documentation. Also I'm still not entirely certain whether the approach taken by the `eclipseWithPlugins` function is the best. I think it is pretty convenient now that I have used it for a few days and I especially like that the `eclipse` executable is the only thing exposed in my Nix environment. But perhaps it could be better?

One improvement that I would like to make for `eclipseWithPlugins` is to support plugins that provide their own executables. In particular I'm thinking about [Eclim](http://eclim.org/).

By the way, while the WIP is in progress I reserve the right to force push at will. I have, for example force pushed in a change that allows to set custom JVM arguments in the Eclipse ini.
