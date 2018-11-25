From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 03:02:09 +0000
Message-ID: <51004.c441411666@nixpkgs.nixlore.dev>
In-Reply-To: <51004@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#issuecomment-441411666
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test/documentation-test
/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash: test/documentation-test: /usr/bin/env: bad interpreter: No such file or directory
make: *** [Makefile:4: test] Error 126
```

Probably need to have `patchShebangs` ran earlier.
