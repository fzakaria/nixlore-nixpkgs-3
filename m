From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python- prefix for python applications?
Date: Mon, 06 Jan 2014 23:25:28 +0000
Message-ID: <1466.c31698713@nixpkgs.nixlore.dev>
In-Reply-To: <1466@nixpkgs.nixlore.dev>
References: <1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1466#issuecomment-31698713
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Domen Kožar notifications@github.com writes:

> Maybe `buildPythonPackage` should be split into `buildPythonModule`
> and `buildPythonApplication` that would set those few things
> correctly?

Probably one inheriting from the other or with a common base. However,
instead of `buildPythonModule` I would keep `buildPythonPackage` as that
is python's nomenclature.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
