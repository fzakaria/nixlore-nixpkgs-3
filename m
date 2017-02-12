From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.argparse was blocking 16.09 channel update
Date: Sun, 12 Feb 2017 10:58:52 +0000
Message-ID: <22697.c279210630@nixpkgs.nixlore.dev>
In-Reply-To: <22697@nixpkgs.nixlore.dev>
References: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697#issuecomment-279210630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since unittest2 has a python2.6 only dependency on argparse, it may help to make argparse a python 2.6 only dependency at first

that's not what the `setup.py` says though.

> taking a quick looks, im also under the impression that most things that depend on argparse are unmaintained messes

Yep...
