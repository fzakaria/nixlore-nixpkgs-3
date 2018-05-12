From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sasmodels: fix build
Date: Sat, 12 May 2018 21:16:36 +0000
Message-ID: <40381.c388583520@nixpkgs.nixlore.dev>
In-Reply-To: <40381@nixpkgs.nixlore.dev>
References: <40381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40381#issuecomment-388583520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40381&attempt_id=f1ea6b03-1dbb-4029-af37-6c677e98430c)

Attempted: python36Packages.sasmodels, python27Packages.sasmodels

Partial log (click to expand)
```
sasmodels/sasview_model.py .......                                       [100%]

==================== 183 passed, 5 skipped in 34.83 seconds ====================
sasmodels/resolution.py ...ssss.....s..                                  [ 95%]
sasmodels/rst2html.py .                                                  [ 96%]
sasmodels/sasview_model.py .......                                       [100%]

==================== 183 passed, 5 skipped in 32.35 seconds ====================
/nix/store/fpw7jrq9bmn3zkq9hm3x6h42q3hcpm0h-python3.6-sasmodels-unstable-2018-04-27
/nix/store/q10hqxyhiflkcjj61c1pfpc96l92zdf6-python2.7-sasmodels-unstable-2018-04-27
```
