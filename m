From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybitmessage: 0.6.2 -> 0.6.3.2
Date: Sun, 05 Aug 2018 23:07:12 +0000
Message-ID: <44510.c410555105@nixpkgs.nixlore.dev>
In-Reply-To: <44510@nixpkgs.nixlore.dev>
References: <44510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44510#issuecomment-410555105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44510&attempt_id=e31ee419-f6bb-44f8-b196-545ff5e410cd)

Attempted: pybitmessage

Partial log (click to expand)
```
cannot build derivation '/nix/store/ic0mn4b0wsv5ghir1r9g6cdqrsmqhm31-python2.7-PyQt-x11-gpl-4.12.drv': 2 dependencies couldn't be built

trying https://github.com/bitmessage/PyBitmessage/archive/0.6.3.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   132    0   132    0     0    349      0 --:--:-- --:--:-- --:--:--   349
100 1091k    0 1091k    0     0   788k      0 --:--:--  0:00:01 --:--:-- 1195k
unpacking source archive /build/0.6.3.2.tar.gz
cannot build derivation '/nix/store/y132wssb1x71w0d6hqk6mfnbb4fidcb0-pybitmessage-0.6.3.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y132wssb1x71w0d6hqk6mfnbb4fidcb0-pybitmessage-0.6.3.2.drv' failed
```
