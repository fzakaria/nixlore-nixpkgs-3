From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-icon-theme: 2017-02-13 -> 2017-11-20
Date: Sat, 13 Jan 2018 10:57:40 +0000
Message-ID: <33801.r88654990@nixpkgs.nixlore.dev>
In-Reply-To: <33801@nixpkgs.nixlore.dev>
References: <33801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33801#pullrequestreview-88654990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```

trying https://github.com/snwh/paper-icon-theme/archive/af0296ecc872ad723fad7dca6e7e89eb85cbb3a8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163    0   163    0     0    163      0 --:--:-- --:--:-- --:--:--   862
100 46.2M  100 46.2M    0     0  15.4M      0  0:00:03  0:00:03 --:--:-- 13.7M
unpacking source archive /private/tmp/nix-build-source.drv-0/af0296ecc872ad723fad7dca6e7e89eb85cbb3a8.tar.gz
output path '/nix/store/2z1mb2b4gr5n6dpqwl2m2vvr3faz6a14-source' has r:sha256 hash '1mkks3dybqfiydpsw0vy9vfbn3l0mqi8lqzxx61rwbll89hy494v' when '18a9zl9lbw9gc3zas49w329xrps4slvkp4nv815nlnmimz8dj85m' was expected
cannot build derivation '/nix/store/9xkavfpgr5s6hyrnsyswvxddhdn7kxjq-paper-icon-theme-2017-11-20.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9xkavfpgr5s6hyrnsyswvxddhdn7kxjq-paper-icon-theme-2017-11-20.drv' failed
```
