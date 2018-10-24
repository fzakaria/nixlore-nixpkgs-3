From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyRFC3339: 0.2 -> 1.1
Date: Wed, 24 Oct 2018 06:55:16 +0000
Message-ID: <48962.c432535389@nixpkgs.nixlore.dev>
In-Reply-To: <48962@nixpkgs.nixlore.dev>
References: <48962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48962#issuecomment-432535389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48962&attempt_id=0f0726d9-6124-40d7-b88a-1ca7ad155795)

Attempted: python36Packages.pyRFC3339

Partial log (click to expand)
```
/nix/store/khj4yg8583s59wyg1vijj005qvaqiqnk-python3.6-nose-1.3.7/lib/python3.6/site-packages/nose/config.py:264: RuntimeWarning: Option 'cover-html-dir' in config file 'setup.cfg' ignored: excluded by runtime environment
  warn(msg, RuntimeWarning)
/nix/store/khj4yg8583s59wyg1vijj005qvaqiqnk-python3.6-nose-1.3.7/lib/python3.6/site-packages/nose/config.py:264: RuntimeWarning: Option 'with-doctest' in config file 'setup.cfg' ignored: excluded by runtime environment
  warn(msg, RuntimeWarning)

----------------------------------------------------------------------
Ran 0 tests in 0.006s

OK
/nix/store/vphk7gvv27sh09v2bwwsg60bk956w86w-python3.6-pyRFC3339-1.1
```
