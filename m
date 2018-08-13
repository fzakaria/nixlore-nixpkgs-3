From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.browser-cookie3: init at 0.6.4
Date: Mon, 13 Aug 2018 12:45:20 +0000
Message-ID: <44562.c412505497@nixpkgs.nixlore.dev>
In-Reply-To: <44562@nixpkgs.nixlore.dev>
References: <44562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44562#issuecomment-412505497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44562&attempt_id=7f012cd0-c2ef-4864-b7f0-7a24c8734a7c)

Attempted: python3.pkgs.browser-cookie3

Partial log (click to expand)
```
Requirement already satisfied: pbkdf2 in /nix/store/l9dqi157528kgmjggwnagh0ma3dncwdv-python3.6-pbkdf2-1.3/lib/python3.6/site-packages (from browser-cookie3==0.6.4) (1.3)
Requirement already satisfied: entrypoints in /nix/store/vayz2a6rcj97hpw74vjac90f9nf96s5q-python3.6-entrypoints-0.2.3/lib/python3.6/site-packages (from keyring->browser-cookie3==0.6.4) (0.2.3)
Installing collected packages: browser-cookie3
Successfully installed browser-cookie3-0.6.4
/private/tmp/nix-build-python3.6-browser-cookie3-0.6.4.drv-0/browser-cookie3-0.6.4
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/if04msy0ncksgy05vj10873037z6m9qb-python3.6-browser-cookie3-0.6.4/lib
patching script interpreter paths in /nix/store/if04msy0ncksgy05vj10873037z6m9qb-python3.6-browser-cookie3-0.6.4
/nix/store/if04msy0ncksgy05vj10873037z6m9qb-python3.6-browser-cookie3-0.6.4
```
