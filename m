From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Wed, 21 Mar 2018 22:36:25 +0000
Message-ID: <37566.c375118507@nixpkgs.nixlore.dev>
In-Reply-To: <37566@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#issuecomment-375118507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37566&attempt_id=3c0ee656-2d03-4d0d-90d7-cdfff30a838e)

Attempted: python2.pkgs.face_recognition, python3.pkgs.face_recognition

Partial log (click to expand)
```
collected 22 items

tests/test_face_recognition.py ......................                    [100%]

========================= 22 passed in 636.35 seconds ==========================
tests/test_face_recognition.py ......................                    [100%]

========================= 22 passed in 640.29 seconds ==========================
/nix/store/4qqn9xkas96rx18mizy8na3pr8v4s72k-python2.7-face_recognition-1.2.1
/nix/store/czfwr3yfnn6k7qjkmixp2kpmirqk1wnf-python3.6-face_recognition-1.2.1
```
