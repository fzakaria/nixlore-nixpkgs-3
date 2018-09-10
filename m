From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.1 -> 1.9.2
Date: Mon, 10 Sep 2018 09:45:08 +0000
Message-ID: <46454.c419853620@nixpkgs.nixlore.dev>
In-Reply-To: <46454@nixpkgs.nixlore.dev>
References: <46454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46454#issuecomment-419853620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46454&attempt_id=3925a966-0314-4614-b82b-80774b4c3711)

Attempted: ranger

Partial log (click to expand)
```
rootdir: /private/tmp/nix-build-ranger-1.9.2.drv-0/source, inifile:
collected 6 items

tests/ranger/container/test_bookmarks.py .                               [ 16%]
tests/ranger/container/test_container.py ..                              [ 50%]
tests/ranger/container/test_fsobject.py ..                               [ 83%]
tests/ranger/core/test_main.py .                                         [100%]

=========================== 6 passed in 0.18 seconds ===========================
/nix/store/6yvsj463lji21vvvbz03mpjhhfdpnxd7-ranger-1.9.2
```
