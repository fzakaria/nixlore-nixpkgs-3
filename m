From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Tue, 05 Jun 2018 10:43:35 +0000
Message-ID: <40771.c394664176@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#issuecomment-394664176
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package causes evaluation errors:

~~~
$ nix-env -qaP --xml --meta 2>&1 >/dev/null
derivation 's-tar-1.5.3' has invalid meta attribute 'override'
derivation 's-tar-1.5.3' has invalid meta attribute 'overrideDerivation'
~~~
