From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Research why was `pythonPath` parameter to `buildPythonPackage` introduced
Date: Fri, 14 Nov 2014 13:37:05 +0000
Message-ID: <4949.c63064987@nixpkgs.nixlore.dev>
In-Reply-To: <4949@nixpkgs.nixlore.dev>
References: <4949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4949#issuecomment-63064987
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should get rid of user pkgs propagation, it was introduced in 2009 and not needed anymore: https://github.com/NixOS/nixpkgs/commit/7c34f5744b63b58a43e20ca628685a7c6d8ff3ac
