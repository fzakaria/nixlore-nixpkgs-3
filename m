From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 12:33:44 +0000
Message-ID: <37044.c373360563@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373360563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37044&attempt_id=ce39d59e-351c-4774-af75-326d90cb6235)

Attempted: python2.pkgs.tensorflow, python3.pkgs.tensorflow

Partial log (click to expand)
```

fetching path ‘/nix/store/mgni3b5nbfn23mq5d82lhdlf5s02z2sz-python2.7-tensorflow-1.5.0’...

*** Downloading ‘https://cache.nixos.org/nar/0gh7kv24l282zddk7m5jyvi6swwfwc3sl9i0fc019yc52fql7cab.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/mgni3b5nbfn23mq5d82lhdlf5s02z2sz-python2.7-tensorflow-1.5.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 26.0M    0 86667    0     0  86667      0  0:05:14 --:--:--  0:05:14 92791
  6 26.0M    6 1648k    0     0   824k      0  0:00:32  0:00:02  0:00:30  799k
 18 26.0M   18 4961k    0     0  2480k      0  0:00:10  0:00:02  0:00:08 1687k
 35 26.0M   35 9417k    0     0  3139k      0  0:00:08  0:00:03  0:00:05 2398k
 59 26.0M   59 15.4M    0     0  3960k      0  0:00:06  0:00:04  0:00:02 3210k
 82 26.0M   82 21.5M    0     0  4409k      0  0:00:06  0:00:05  0:00:01 4407k
100 26.0M  100 26.0M    0     0  4438k      0  0:00:06  0:00:06 --:--:-- 5464k

/nix/store/mgni3b5nbfn23mq5d82lhdlf5s02z2sz-python2.7-tensorflow-1.5.0
/nix/store/c4nzriyslp6gsc0cix0f6kds26ardfir-python3.6-tensorflow-1.5.0
```
