From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Fix platforms issues with `nix-env -qaP -f . --xml --meta`
Date: Tue, 29 May 2018 19:13:43 +0000
Message-ID: <41216.c392906257@nixpkgs.nixlore.dev>
In-Reply-To: <41216@nixpkgs.nixlore.dev>
References: <41216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41216#issuecomment-392906257
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get an evaluation error at 094753cb10d:

~~~
$ nix-env -qaP --xml --meta >/dev/null
derivation 's-tar-1.5.3' has invalid meta attribute 'override'
derivation 's-tar-1.5.3' has invalid meta attribute 'overrideDerivation'
~~~

Is this related?
