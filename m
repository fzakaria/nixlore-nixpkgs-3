From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.qtermwidget: 0.8.0 -> 0.9.0
Date: Sat, 23 Jun 2018 20:30:45 +0000
Message-ID: <42457.c399708793@nixpkgs.nixlore.dev>
In-Reply-To: <42457@nixpkgs.nixlore.dev>
References: <42457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42457#issuecomment-399708793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42457&attempt_id=9b0cbdd8-72eb-406d-902e-497163fb8611)

Attempted: lxqt.qtermwidget

Partial log (click to expand)
```

trying https://github.com/lxde/qtermwidget/archive/0.9.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    235      0 --:--:-- --:--:-- --:--:--   235
100   123    0   123    0     0    180      0 --:--:-- --:--:-- --:--:--  120k
100  203k    0  203k    0     0   124k      0 --:--:--  0:00:01 --:--:--  124k
unpacking source archive /private/tmp/nix-build-source.drv-0/0.9.0.tar.gz
cannot build derivation '/nix/store/g3hc0ir29rd615j8h494my4i43zxxrqq-qtermwidget-0.9.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g3hc0ir29rd615j8h494my4i43zxxrqq-qtermwidget-0.9.0.drv' failed
```
