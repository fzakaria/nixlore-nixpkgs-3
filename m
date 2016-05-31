From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce Elm closure
Date: Tue, 31 May 2016 08:29:46 +0000
Message-ID: <15800.c222624468@nixpkgs.nixlore.dev>
In-Reply-To: <15800@nixpkgs.nixlore.dev>
References: <15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15800#issuecomment-222624468
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think so, npm has binary compiled elm in 80M: 

```
$ du -sh node_modules/elm/Elm-Platform/0.17.0/.cabal-sandbox/bin/
78M     node_modules/elm/Elm-Platform/0.17.0/.cabal-sandbox/bin/
```

All statically compiled
