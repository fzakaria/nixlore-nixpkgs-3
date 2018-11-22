From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Thu, 22 Nov 2018 09:25:46 +0000
Message-ID: <50834.c440966193@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-440966193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=31590cf5-b980-4a5d-b6c0-9265ff840116)

Attempted: pyCA

Partial log (click to expand)
```
test_start_capture (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_recording_command_failure (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigkill (tests.test_capture.TestPycaCapture) ... ok
test_start_capture_sigterm (tests.test_capture.TestPycaCapture) ... ok

----------------------------------------------------------------------
Ran 33 tests in 5.132s

OK
/nix/store/b348djhpc8v0brjc99x3064zgnkwiv1x-pyCA-2.1
```
