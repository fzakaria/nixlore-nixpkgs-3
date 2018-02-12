From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 20:26:16 +0000
Message-ID: <34899.c365051038@nixpkgs.nixlore.dev>
In-Reply-To: <34899@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#issuecomment-365051038
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `catfish`, I get
```
$ /nix/store/w6b1s0083xbzykg3rp5cfj188d1vkyj2-catfish-1.4.4/bin/catfish 
Traceback (most recent call last):
  File "/nix/store/w6b1s0083xbzykg3rp5cfj188d1vkyj2-catfish-1.4.4/bin/..catfish-wrapped-wrapped", line 27, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/fqh6kkiws3gll6z0afgk7mwwj9xkp694-python2.7-pygobject-3.26.1/lib/python2.7/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
