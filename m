From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPythonPackage` does not seem to propagate inputs passed via directory
Date: Tue, 24 Mar 2015 18:52:38 +0000
Message-ID: <6955.c85640839@nixpkgs.nixlore.dev>
In-Reply-To: <6955@nixpkgs.nixlore.dev>
References: <6955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6955#issuecomment-85640839
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do `cd foo` and then `nix-shell`, this should work. This needs to be fixed or documented properly (by using setup.py in source, not the one that is local).
