From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sasmodels: fix build
Date: Sat, 12 May 2018 20:36:09 +0000
Message-ID: <40381.c388581260@nixpkgs.nixlore.dev>
In-Reply-To: <40381@nixpkgs.nixlore.dev>
References: <40381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40381#issuecomment-388581260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40381&attempt_id=be1afd11-9aa7-448a-8ba2-da03a5ea7fdc)

Attempted: python36Packages.sasmodels, python27Packages.sasmodels, sasview

Partial log (click to expand)
```
sasmodels/exception.py .                                                 [ 46%]
sasmodels/generate.py .                                                  [ 47%]
sasmodels/model_test.py ................................................ [ 72%]
............................                                             [ 87%]
sasmodels/resolution.py ...ssss.....s..                                  [ 95%]
sasmodels/rst2html.py .                                                  [ 96%]
sasmodels/sasview_model.py .......                                       [100%]

==================== 183 passed, 5 skipped in 29.99 seconds ====================
error: build of '/nix/store/lri75g9yi91vz3kqggbwdsapvhp80hjm-sasview-4.1.2.drv' failed
```
