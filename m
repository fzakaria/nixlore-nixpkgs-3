From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: several fixes
Date: Wed, 06 Sep 2017 18:13:01 +0000
Message-ID: <28884.c327568657@nixpkgs.nixlore.dev>
In-Reply-To: <28884@nixpkgs.nixlore.dev>
References: <28884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28884#issuecomment-327568657
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces evaluation errors into Nixpkgs: 

~~~
$ nix-env -qaP --xml --meta 2>&1 >/dev/null
derivation ‘python2.7-pytest-warnings-0.3.0’ has invalid meta attribute ‘homepage’
derivation ‘python3.6-pytest-warnings-0.3.0’ has invalid meta attribute ‘homepage’
~~~
