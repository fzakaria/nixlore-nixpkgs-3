From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:39:06 +0000
Message-ID: <37462.c380068328@nixpkgs.nixlore.dev>
In-Reply-To: <37462@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#issuecomment-380068328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37462&attempt_id=27ef4899-e08d-4211-bf93-6d00af7653b2)

Attempted: python2.pkgs.progressbar231, python2.pkgs.progressbar33, python3.pkgs.progressbar33, python2.pkgs.bitmath, python3.pkgs.bitmath

Partial log (click to expand)
```
query device capacity works on a happy Linux host ... ok
test_query_device_capacity_mac_everything_is_wonderful (tests.test_query_device_capacity.TestQueryDeviceCapacity)
query device capacity works on a happy Mac OS X host ... ok
test_query_device_capacity_non_posix_system_fails (tests.test_query_device_capacity.TestQueryDeviceCapacity)
query device capacity fails on a non-posix host ... ok

----------------------------------------------------------------------
Ran 211 tests in 0.025s

OK
```
