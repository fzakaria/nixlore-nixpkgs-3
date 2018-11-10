From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-icon-theme: 15.12.59 -> 15.12.60
Date: Sat, 10 Nov 2018 10:11:48 +0000
Message-ID: <50153.c437573087@nixpkgs.nixlore.dev>
In-Reply-To: <50153@nixpkgs.nixlore.dev>
References: <50153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50153#issuecomment-437573087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50153&attempt_id=2c550d8b-c22c-4718-958a-58dcea737f88)

Attempted: deepin.deepin-icon-theme

Partial log (click to expand)
```

trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.60.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    780      0 --:--:-- --:--:-- --:--:--   780
100 11.6M    0 11.6M    0     0  7160k      0 --:--:--  0:00:01 --:--:--  9.9M
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.60.tar.gz
fixed-output derivation produced path '/nix/store/d3ikfbiaxfv61nfaxq3pc4yman0p98lm-source' with sha256 hash '01phj73njrivpjxf33q6v3gyzbbal6mhxkrjxdcc8ai2wsv3bmsh' instead of the expected hash '01iaxi4x4zic67yz9khjwl516wb3rnajcfqrkwaich8209isk6yf'
cannot build derivation '/nix/store/mbnjb2zc15vjc70vhrxnfslf6gdk71d8-deepin-icon-theme-15.12.60.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mbnjb2zc15vjc70vhrxnfslf6gdk71d8-deepin-icon-theme-15.12.60.drv' failed
```
