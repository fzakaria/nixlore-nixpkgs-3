From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: init at 0.3.1
Date: Sun, 29 May 2016 23:42:17 +0000
Message-ID: <15817.c222389671@nixpkgs.nixlore.dev>
In-Reply-To: <15817@nixpkgs.nixlore.dev>
References: <15817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15817#issuecomment-222389671
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's strange. It has checkouted successfully for me. Relevant `cabal2nix` output (with the line I suggested above and tag `0.3.1-alpha`):

```
  version = "0.3.1";
  src = fetchgit {
    url = "http://github.com/avh4/elm-format";
    sha256 = "04kl50kzvjf4i140dlhs6f9fd2wmk6cnvyfamx2xh8vbwbnwrkj4";
    rev = "0637f3772de2297d12ea35f5b66961e1d827552c";
  }
```
