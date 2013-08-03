From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sat, 03 Aug 2013 13:25:47 +0000
Message-ID: <792.c22054868@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-22054868
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`recursivePthLoader` is used by `buildPythonPackage` to load a dependency's dependencies, i.e. it is needed.
