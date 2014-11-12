From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Research why was `pythonPath` parameter to `buildPythonPackage` introduced
Date: Wed, 12 Nov 2014 12:25:59 +0000
Message-ID: <4949.c62710662@nixpkgs.nixlore.dev>
In-Reply-To: <4949@nixpkgs.nixlore.dev>
References: <4949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4949#issuecomment-62710662
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because those are added to `PYTHONPATH` in generated wrapper scripts. This might not be the case anymore.
