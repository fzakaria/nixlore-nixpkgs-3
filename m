From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Wed, 21 Mar 2018 20:49:24 +0000
Message-ID: <37566.c375090736@nixpkgs.nixlore.dev>
In-Reply-To: <37566@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#issuecomment-375090736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37566&attempt_id=424f21dd-fc3c-4e70-8865-30c0d68bfe91)

Attempted: python2.pkgs.face_recognition, python3.pkgs.face_recognition

Partial log (click to expand)
```
test_raw_face_landmarks (tests.test_face_recognition.Test_face_recognition) ... ok
test_raw_face_locations (tests.test_face_recognition.Test_face_recognition) ... ok
test_raw_face_locations_32bit_image (tests.test_face_recognition.Test_face_recognition) ... ok
test_raw_face_locations_batched (tests.test_face_recognition.Test_face_recognition) ... ok

----------------------------------------------------------------------
Ran 22 tests in 285.080s

OK
error: build of '/nix/store/9bq6i0afkjj520z8820ln4sjgllh2v66-python3.6-face_recognition-1.2.1.drv' failed
```
