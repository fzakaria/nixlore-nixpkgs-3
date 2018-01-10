From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Wed, 10 Jan 2018 14:08:53 +0000
Message-ID: <33679.r87845341@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#pullrequestreview-87845341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```

fetching path ‘/nix/store/5hx1kiwg3zp3is41pfyrq67bdrpym0bw-zstd-1.3.3’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/1qkjk64xgv2l9rrkzaddiqf04fa3f93n31bi01yiw27cjri48x8r.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/5hx1kiwg3zp3is41pfyrq67bdrpym0bw-zstd-1.3.3’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  247k  100  247k    0     0   247k      0  0:00:01  0:00:01 --:--:--  217k
100  247k  100  247k    0     0   247k      0  0:00:01  0:00:01 --:--:--  217k

building path(s) ‘/nix/store/xv9xbqmlzxb0b3aai73m13iy0v36r8yg-append-initrd-secrets’
error: a ‘aarch64-linux’ is required to build ‘/nix/store/5kvcmpvrm9bd27a8rniymiq0qir035c5-append-initrd-secrets.drv’, but I am a ‘x86_64-linux’
```
