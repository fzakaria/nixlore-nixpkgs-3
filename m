From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2: 2.7.1 -> 2.7.5
Date: Tue, 18 Sep 2018 09:49:27 +0000
Message-ID: <46316.c422329479@nixpkgs.nixlore.dev>
In-Reply-To: <46316@nixpkgs.nixlore.dev>
References: <46316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46316#issuecomment-422329479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46316&attempt_id=65547794-041b-4cc6-a27c-2118a780486a)

Attempted: pythonPackages.psycopg2

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-psycopg2-2.7.5.drv-0/psycopg2-2.7.5/dist /private/tmp/nix-build-python2.7-psycopg2-2.7.5.drv-0/psycopg2-2.7.5
Processing ./psycopg2-2.7.5-cp27-cp27mu-macosx_10_10_x86_64.whl
Installing collected packages: psycopg2
Successfully installed psycopg2-2.7.5
/private/tmp/nix-build-python2.7-psycopg2-2.7.5.drv-0/psycopg2-2.7.5
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kbj47br82ns7ivmp1dzc93v4fawh04iv-python2.7-psycopg2-2.7.5/lib
patching script interpreter paths in /nix/store/kbj47br82ns7ivmp1dzc93v4fawh04iv-python2.7-psycopg2-2.7.5
/nix/store/kbj47br82ns7ivmp1dzc93v4fawh04iv-python2.7-psycopg2-2.7.5
```
