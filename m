From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.bokeh: 0.13.0 -> 1.0.0
Date: Fri, 26 Oct 2018 20:27:09 +0000
Message-ID: <49184.c433533505@nixpkgs.nixlore.dev>
In-Reply-To: <49184@nixpkgs.nixlore.dev>
References: <49184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49184#issuecomment-433533505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49184&attempt_id=ae27b762-6038-45bb-94bd-72c766d9b700)

Attempted: python36Packages.bokeh

Partial log (click to expand)
```
cannot build derivation '/nix/store/z5kcyy0fc09z7b06ilivy9fqzixqvgpc-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built

trying https://files.pythonhosted.org/packages/source/s/selenium/selenium-3.14.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  835k  100  835k    0     0  2920k      0 --:--:-- --:--:-- --:--:-- 2920k
cannot build derivation '/nix/store/sccbqvv95acnl5i6nf415n26v8scd0vr-python3.6-selenium-3.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgknphc98czcyhvn53k2alcw49jvmv3q-python3.6-bokeh-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pgknphc98czcyhvn53k2alcw49jvmv3q-python3.6-bokeh-1.0.0.drv' failed
```
