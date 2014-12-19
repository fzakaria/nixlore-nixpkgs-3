From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: mention nix-shell works only when setup.py file is present
Date: Fri, 19 Dec 2014 13:07:36 +0000
Message-ID: <5394.c67635685@nixpkgs.nixlore.dev>
In-Reply-To: <5394@nixpkgs.nixlore.dev>
References: <5394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5394#issuecomment-67635685
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on the method used and there are various methods mentioned across the wiki (`buildPythonPackage` vs. `mkDerivation`).

I just find it easier to use raw `mkDerivation` instead.
