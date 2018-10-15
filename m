From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Mon, 15 Oct 2018 07:48:45 +0000
Message-ID: <46304.c429742212@nixpkgs.nixlore.dev>
In-Reply-To: <46304@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#issuecomment-429742212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46304&attempt_id=b1a07142-b674-4d5b-a7b7-d9fd522e9e91)

Attempted: python3Packages.gpgme

Partial log (click to expand)
```
   You probably have to install the development version of the Python package
   for your distribution.  The exact name of this package varies among them.
  ============================================================================

configure: error:
***
*** Please install the python development packages.
***
builder for '/nix/store/xvviaf9nfjbxy49z5qm9329z1kwz7cvs-gpgme-1.12.0.drv' failed with exit code 1
error: build of '/nix/store/xvviaf9nfjbxy49z5qm9329z1kwz7cvs-gpgme-1.12.0.drv' failed
```
