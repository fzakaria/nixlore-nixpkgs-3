From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attic: fix path to OPENSSL headers.
Date: Thu, 18 Dec 2014 08:56:12 +0000
Message-ID: <5374.c67457761@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374#issuecomment-67457761
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms is implicitly there because of buildPythonPackage. But maybe we should add it anyway (since this is a python _application_ and not a module in python-packages.nix)? And +1 for maintainers.
