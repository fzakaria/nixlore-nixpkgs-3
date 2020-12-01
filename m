From: "alexandru-bitlan" <alexandru-bitlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: viber -- wrong sha256
Date: Tue, 01 Dec 2020 08:00:10 +0000
Message-ID: <67185.c736294370@nixpkgs.nixlore.dev>
In-Reply-To: <67185@nixpkgs.nixlore.dev>
References: <67185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67185#issuecomment-736294370
X-GitHub-Login: alexandru-bitlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but in my case the SHA got is different:
```
trying https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 95.0M  100 95.0M    0     0  10.7M      0  0:00:08  0:00:08 --:--:-- 11.0M
hash mismatch in fixed-output derivation '/nix/store/gb3nafqslnmmrz3853wxll4k4vdjj68b-viber.deb':
  wanted: sha256:06mp2wvqx4y6rd5gs2mh442qcykjrrvwnkhlpx0lara331i2p0lj
  got:    sha256:0rs26x0lycavybn6k1hbb5kzms0zzcmxlrmi4g8k7vyafj6s8dqh
```
