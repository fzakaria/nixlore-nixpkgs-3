From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 22:35:54 +0000
Message-ID: <50379.c439215437@nixpkgs.nixlore.dev>
In-Reply-To: <50379@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#issuecomment-439215437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50379&attempt_id=70cb26dc-529d-4d59-a612-96dbe10613d3)

Attempted: anki

Partial log (click to expand)
```
tests/test_schedv1.py ...............................                    [ 66%]
tests/test_schedv2.py ...................................                [ 95%]
tests/test_stats.py ...                                                  [ 97%]
tests/test_undo.py ..                                                    [ 99%]
tests/test_utils.py .                                                    [100%]

========================= 122 passed in 15.99 seconds ==========================
pytestcachePhase
postPatchMkspecs
/nix/store/pl7ny7dxwn71cqn73wg0j3rgdvqzz641-anki-2.1.6-beta1
```
