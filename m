From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github: *.nix files have no syntax highlighting anymore
Date: Sat, 26 Mar 2016 10:23:36 +0000
Message-ID: <14213.c201752603@nixpkgs.nixlore.dev>
In-Reply-To: <14213@nixpkgs.nixlore.dev>
References: <14213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14213#issuecomment-201752603
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(testing)

``` nix
{ stdenv }:

stdenv.mkDerivation {
  name = "foo";
}
```
