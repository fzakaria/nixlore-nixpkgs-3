From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxPython: 3.0.0.0 -> 3.0.2.0 & refactor to use buildPythonPackage
Date: Sat, 05 Sep 2015 16:54:57 +0000
Message-ID: <9665.c137976760@nixpkgs.nixlore.dev>
In-Reply-To: <9665@nixpkgs.nixlore.dev>
References: <9665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9665#issuecomment-137976760
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a try to the generic.nix pattern to unite the derivation for the two versions of wxPython.

The wxPython packages are now enabled only for python2.7 (there is no upstream support for python3).

Travis failed but the rebuild went through locally without error.
