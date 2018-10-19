From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: use send2trash from nixpkgs
Date: Fri, 19 Oct 2018 18:51:02 +0000
Message-ID: <48718.c431462254@nixpkgs.nixlore.dev>
In-Reply-To: <48718@nixpkgs.nixlore.dev>
References: <48718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48718#issuecomment-431462254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48718&attempt_id=e0b7a9ab-f035-4467-b08f-7dac59d4e363)

Attempted: anki

Partial log (click to expand)
```
tests/test_media.py .....                                                [ 52%]
tests/test_models.py ..........                                          [ 61%]
tests/test_sched.py ...............................                      [ 90%]
tests/test_stats.py ...                                                  [ 93%]
tests/test_undo.py ..                                                    [ 95%]
tests/test_upgrade.py .....                                              [100%]

========================= 107 passed in 19.27 seconds ==========================
pytestcachePhase
/nix/store/z541zjfx5v0505aswz6gan5n2rjs6prh-anki-2.0.52
```
