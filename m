From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Fri, 06 Apr 2018 10:53:32 +0000
Message-ID: <37762.c379219169@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#issuecomment-379219169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37762&attempt_id=3a7ac2e0-818a-42f6-8efc-3b0cd7217ade)

Attempted: python2.pkgs.hdbscan, python3.pkgs.hdbscan

Partial log (click to expand)
```
trying https://github.com/scikit-learn-contrib/hdbscan/archive/0.8.12.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   136    0   136    0     0    247      0 --:--:-- --:--:-- --:--:--   247
100 10.0M    0 10.0M    0     0  2146k      0 --:--:--  0:00:04 --:--:-- 3092k
unpacking source archive /build/0.8.12.tar.gz
fixed-output derivation produced path '/nix/store/kklhm9yrxg9z3cryjp8y90hdv98hsphj-source' with sha256 hash '1z8396z0fh7w6gv2hgb7cykn9qm7l4pzgvk9kbdi18mvba6bq9fi' instead of the expected hash '1rs4kwd5nbb1x1n29h7saygynqyyyi7mqmra3fxc9hdc3flazvcn'
cannot build derivation '/nix/store/086wvl5rljfzn4byiksl5j78x4b6lvk2-python2.7-hdbscan-0.8.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qcgkymriykxisaa5fmhz3f0hjyflw3ai-python3.6-hdbscan-0.8.12.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/086wvl5rljfzn4byiksl5j78x4b6lvk2-python2.7-hdbscan-0.8.12.drv', '/nix/store/qcgkymriykxisaa5fmhz3f0hjyflw3ai-python3.6-hdbscan-0.8.12.drv' failed
```
