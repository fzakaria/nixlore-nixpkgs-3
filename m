From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: evilwm-1.1.1
Date: Fri, 22 Jul 2016 09:59:29 +0000
Message-ID: <17104.c234504879@nixpkgs.nixlore.dev>
In-Reply-To: <17104@nixpkgs.nixlore.dev>
References: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104#issuecomment-234504879
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Initially I took `dwm`'s `default.nix` as the prototype: so if e.g. `sed -i` caused this package to not build on MacOS/Darwin, then the same should be for `dwm` itself. I could touch it too by the way, should I?
