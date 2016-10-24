From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opa: update
Date: Mon, 24 Oct 2016 17:00:55 +0000
Message-ID: <19806.c255800354@nixpkgs.nixlore.dev>
In-Reply-To: <19806@nixpkgs.nixlore.dev>
References: <19806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19806#issuecomment-255800354
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build for me:

```
make flags: SHELL=/nix/store/vjm2a2zviphmxiz7j1ghl2dcw6f401bl-bash-4.3-p46/bin/bash    
yes
checking for gcc option to accept ISO C89... ./z_pp.pl x86_64
/nix/store/vjm2a2zviphmxiz7j1ghl2dcw6f401bl-bash-4.3-p46/bin/bash: ./z_pp.pl: /usr/bin/env: bad interpreter: No such file or directory
project.mak:137: depend: No such file or directory
make: *** [project.mak:110: z.ml] Error 126
builder for ‘/nix/store/5fyn1aprwqlx7gdmd3w8hf6r978s5kcv-zarith-1.4.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/gi9v1jagwrpj6g79bbb0sal1h372k26i-cryptokit-1.11.drv’: 1 dependencies couldn't be built
killing process 24633
killing process 24576
cannot build derivation ‘/nix/store/hy8rvyybnh8fk4bz660akqhv43dq25z6-opa-4310.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hy8rvyybnh8fk4bz660akqhv43dq25z6-opa-4310.drv’ failed
exit 100
```
