From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hexen fails to build; recipe for target 'm_misc.o' failed
Date: Wed, 26 Aug 2015 09:56:46 +0000
Message-ID: <9421.c134930323@nixpkgs.nixlore.dev>
In-Reply-To: <9421@nixpkgs.nixlore.dev>
References: <9421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9421#issuecomment-134930323
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the `meta.platforms` attribute to `stdenv.lib.i686` should be enough.
