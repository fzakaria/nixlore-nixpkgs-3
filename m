From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Sat, 08 Jun 2019 13:17:41 +0000
Message-ID: <62267.c500123513@nixpkgs.nixlore.dev>
In-Reply-To: <62267@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#issuecomment-500123513
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F I tried to build but got this error:
```
trying https://github.com/NLnetLabs/routinator/archive/0.4.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/zhhnxn9np7ly8gdycldvkdkzc7sgkjrq-python3.7-setuptools-41.0.1' from 'https://cache.nixos.org'...
100   127    0   127    0     0    542      0 --:--:-- --:--:-- --:--:--   542
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/xk45j3452jwbv32a09chc2bfzz1p4xqw-source.drv' failed with exit code 1
cannot build derivation '/nix/store/lii1pq9qgbjf7p691ijnl0prwqj09jx6-routinator-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lii1pq9qgbjf7p691ijnl0prwqj09jx6-routinator-0.4.0.drv' failed
```
