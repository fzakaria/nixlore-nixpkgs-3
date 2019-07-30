From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Tue, 30 Jul 2019 07:53:26 +0000
Message-ID: <64195.c516307959@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-516307959
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.ci/?key=nixos/nixpkgs.64195&attempt_id=28e2cb65-861c-4a10-b40c-be302ba382f7

has

```
============================= test session starts ==============================
platform darwin -- Python 3.7.4, pytest-4.6.3, py-1.7.0, pluggy-0.12.0
rootdir: /nix/store/zr1yaxwiprrpgxa3caf76iy4fzjblr26-python3.7-scikits.odes-2.4.0/lib/python3.7/site-packages/scikits/odes/tests
collected 81 items
test_dae.py ....                                                         [  4%]
test_dop.py .                                                            [  6%]
test_get_info.py .....                                                   [ 12%]
building of '/nix/store/zx1w1rm5b8flkjsjd90nzxcg1hyznjv9-python3.7-scikits.odes-2.4.0.drv' timed out after 3600 seconds
error: build of '/nix/store/zx1w1rm5b8flkjsjd90nzxcg1hyznjv9-python3.7-scikits.odes-2.4.0.drv' failed
```

so I am not sure why we see "all checks have passed".

Oh I see - it has a "neutral" build status.
