From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Mon, 09 Dec 2019 20:11:26 +0000
Message-ID: <74619.c563415023@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-563415023
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimal example that reproduces the problem - https://github.com/exarkun/minimal-usersite-repro-nixos.  I still haven't managed to untangle how Python packaging works in Nixpkgs well enough to see why the referenced revision matters, though.

I hope someone with more experience (@FRidh ?) can take a look.  Right now it _seems_ like all Python packages that use namespace packages are broken?
