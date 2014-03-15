From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: Add option to not pass old-and-unmanageable.
Date: Sat, 15 Mar 2014 08:00:15 +0000
Message-ID: <1956.c37720051@nixpkgs.nixlore.dev>
In-Reply-To: <1956@nixpkgs.nixlore.dev>
References: <1956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1956#issuecomment-37720051
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 could you show an example package? We're patching setup.py to import setuptools before distutils so monkeypatching happens before distutils is imported. That should make all packages setuptools aware
