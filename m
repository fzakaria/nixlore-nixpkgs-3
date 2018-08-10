From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Fri, 10 Aug 2018 07:53:51 +0000
Message-ID: <43865.c412005904@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-412005904
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think this is fine. It seems annoying that there isn't one invocation of `cabal2nix` which will generate this file but I can't get it to work.

For example:

```
cabal2nix https://github.com/diku-dk/futhark --hpack --revision v0.6.2
```
