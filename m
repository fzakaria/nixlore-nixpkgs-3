From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 13:36:48 +0000
Message-ID: <34835.c364752150@nixpkgs.nixlore.dev>
In-Reply-To: <34835@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#issuecomment-364752150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34835&attempt_id=8927b4ce-91cf-4057-a75a-e1d6b078595a)

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.4, pytest-3.4.0, py-1.5.2, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 2 items

test/test_window.py ..                                                   [100%]

=========================== 2 passed in 0.35 seconds ===========================
/nix/store/fkabi7jf1janbwnq4miqz6pb0bn4x51c-python2.7-i3ipc-1.4.0
/nix/store/4wmix95jfdkxz7xv09p62psjaqgh7k7l-python3.6-i3ipc-1.4.0
```
