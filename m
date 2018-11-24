From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:46:20 +0000
Message-ID: <50834.c441358804@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441358804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=ea7072a5-ae4e-4feb-8486-feea26243254)

Attempted: pyCA, pythonPackages.sdnotify, python36Packages.sdnotify

Partial log (click to expand)
```
test_start_capture_sigkill (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigterm (tests.test_capture.TestPycaCapture) ... ok

----------------------------------------------------------------------
Ran 33 tests in 4.931s

OK
/nix/store/6223irp3yi7nz7dbrvfm9kqwzkr61r50-pyca-2.1
/nix/store/dx3lgdgvw17piji384kdwjmprk9q62sa-python2.7-sdnotify-0.3.2
/nix/store/8jca0k10qrkb5lrmjmn2zphyzpjhcvc0-python3.6-sdnotify-0.3.2
```
