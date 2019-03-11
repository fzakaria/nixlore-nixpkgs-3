From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termtosvg: tests are now available from pypi
Date: Mon, 11 Mar 2019 19:41:08 +0000
Message-ID: <57433.c471692382@nixpkgs.nixlore.dev>
In-Reply-To: <57433@nixpkgs.nixlore.dev>
References: <57433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57433#issuecomment-471692382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means we can now use `fetchPypi` instead of `fetchFromGitHub`, which is preferred for Python packages:

https://github.com/NixOS/nixpkgs/blob/c6ed0f964bdfb322fc19f1b2bb1f787119f54738/pkgs/tools/misc/termtosvg/default.nix#L8-L13
