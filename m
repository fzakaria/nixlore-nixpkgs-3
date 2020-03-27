From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Fri, 27 Mar 2020 17:46:26 +0000
Message-ID: <61253.r383075891@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#pullrequestreview-383075891
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting a test failure:
```
      videos = cfg['video_sets'].keys()
  AttributeError: 'NoneType' object has no attribute 'keys'
cannot build derivation '/nix/store/yh04y7kwc5pihxsvjrbk801s7w10mn8s-env.drv': 1 dependencies couldn't be built
[6 built (1 failed), 3 copied (0.6 MiB), 0.1 MiB DL]
error: build of '/nix/store/yh04y7kwc5pihxsvjrbk801s7w10mn8s-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/61253
1 package failed to build:
python37Packages.deeplabcut

2 package built:
python37Packages.tensorpack python38Packages.tensorpack
```
