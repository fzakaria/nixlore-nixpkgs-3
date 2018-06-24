From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180512 -> 20180622
Date: Sun, 24 Jun 2018 04:12:39 +0000
Message-ID: <42479.c399727581@nixpkgs.nixlore.dev>
In-Reply-To: <42479@nixpkgs.nixlore.dev>
References: <42479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42479#issuecomment-399727581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42479&attempt_id=49351b58-05a3-43f3-bb7a-f1962620ff70)

Attempted: neomutt

Partial log (click to expand)
```
building '/nix/store/j6fyw0pwdjgnf9ngpimn08p76pv8fqb4-source.drv'...

trying https://github.com/neomutt/neomutt/archive/neomutt-20180622.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   133    0   133    0     0    232      0 --:--:-- --:--:-- --:--:--   232
100 2704k  100 2704k    0     0  1507k      0  0:00:01  0:00:01 --:--:-- 3654k
unpacking source archive /private/tmp/nix-build-source.drv-0/neomutt-20180622.tar.gz
cannot build derivation '/nix/store/0125kmh1srn6iwkac1dnh13dcpv5dl6p-neomutt-20180622.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0125kmh1srn6iwkac1dnh13dcpv5dl6p-neomutt-20180622.drv' failed
```
