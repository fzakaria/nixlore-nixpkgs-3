From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Research why was `pythonPath` parameter to `buildPythonPackage` introduced
Date: Sun, 17 May 2015 17:48:26 +0000
Message-ID: <4949.c102826843@nixpkgs.nixlore.dev>
In-Reply-To: <4949@nixpkgs.nixlore.dev>
References: <4949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4949#issuecomment-102826843
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `pythonPath` is there to add packages for `wrapPythonPrograms` bash function that wraps binaries in `bin`
