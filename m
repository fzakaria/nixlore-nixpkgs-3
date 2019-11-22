From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 22 Nov 2019 11:51:13 +0000
Message-ID: <73720.r321496907@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#pullrequestreview-321496907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your package expression is missing proper whitespace, see most other expressions in nixpkgs.

```
{ stdenv }:

stdenv.mkDerivation { 
  pname = ...
  version = ...

  src = ...

  buildInputs = ...

  installPhase = ''...
  '';

  meta = {
  # these aren't usually separated by whitespace
  }
}
```
