From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 13:36:49 +0000
Message-ID: <34835.c364752152@nixpkgs.nixlore.dev>
In-Reply-To: <34835@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#issuecomment-364752152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34835&attempt_id=71ed64b2-5e38-4696-aece-85dfaef9830c)

Partial log (click to expand)
```
i3ipc/i3ipc.py:10: in <module>
    from enum import Enum
E   ImportError: No module named enum
!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 1 error in 0.31 seconds ============================
test/test_window.py ..                                                   [100%]

=========================== 2 passed in 0.75 seconds ===========================
/nix/store/w1r1q0cj4l8hhxnkkn56jdpfwsxil9ck-python2.7-i3ipc-1.4.0
/nix/store/rqqqs8x14d40mcr2ighrgmccjnf7p965-python3.6-i3ipc-1.4.0
```
