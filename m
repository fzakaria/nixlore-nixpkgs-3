From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 184.0.0 -> 190.0.1
Date: Thu, 08 Mar 2018 20:57:41 +0000
Message-ID: <36564.c371621977@nixpkgs.nixlore.dev>
In-Reply-To: <36564@nixpkgs.nixlore.dev>
References: <36564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36564#issuecomment-371621977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36564&attempt_id=f486dc52-7d3b-4bc3-b6ef-15d421395a36)

Partial log (click to expand)
```
copying path '/nix/store/4agb6336v4cdwk43w8iiwvww1gpjb50h-python2.7-crcmod-1.7' from 'https://cache.nixos.org'...
building '/nix/store/7wbyx3a1gb59w5g50sjajn67f0d5mwca-google-cloud-sdk-190.0.1-darwin-x86_64.tar.gz.drv'...

trying https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-190.0.1-darwin-x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 14.0M  100 14.0M    0     0  8614k      0  0:00:01  0:00:01 --:--:-- 8614k
output path '/nix/store/sn3w3v8wbyhy4ggg8w9w7kb03rpbv48q-google-cloud-sdk-190.0.1-darwin-x86_64.tar.gz' has sha256 hash '0c4jj580f7z6phiw4zhd32dlf4inkrxy3cig6ng66fi4zi6vnpc9' when '1h4m70fk3hri4lgm9lh2pm0v196nc2r3hpf42h3xx5k7sqklsns2' was expected
cannot build derivation '/nix/store/kz68s8q6g1xls6x8i8ajj6b7cvvs4mq7-google-cloud-sdk-190.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kz68s8q6g1xls6x8i8ajj6b7cvvs4mq7-google-cloud-sdk-190.0.1.drv' failed
```
