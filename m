From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Thu, 17 Nov 2016 12:51:01 +0000
Message-ID: <20461.c261238921@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261238921
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesa` doesn't seem to depend on `llvm`—Nix took one from the cache.

```
*** Downloading ‘https://cache.nixos.org/nar/1y90k9rq1mjxd6b594gshzxnizgvmq26zjdfjkxvfc53vixw63g1.nar.xz’ to ‘/nix/store/8rkvqz2x0hr23313qk2wi1ap7nffzj1k-mesa-13.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1160  100  1160    0     0    780      0  0:00:01  0:00:01 --:--:--   783

/nix/store/8rkvqz2x0hr23313qk2wi1ap7nffzj1k-mesa-13.0.1
```
