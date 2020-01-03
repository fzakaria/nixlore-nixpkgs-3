From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnooper: init at 0.3.0
Date: Fri, 03 Jan 2020 17:27:23 +0000
Message-ID: <60228.r338186908@nixpkgs.nixlore.dev>
In-Reply-To: <60228@nixpkgs.nixlore.dev>
References: <60228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60228#pullrequestreview-338186908
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM
has tests :+1: 

failures appear to be upstream issues
```
[5 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/c07fmi7g9j9ggfy9jkwcddq53ycny9g0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/60228
2 package failed to build:
python38Packages.pysnooper python38Packages.python-toolbox

3 package built:
python27Packages.pysnooper python37Packages.pysnooper python37Packages.python-toolbox
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
