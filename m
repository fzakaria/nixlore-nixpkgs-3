From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 10:29:05 +0000
Message-ID: <49327.c433692860@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433692860
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get any hash mismatches, both on linux and darwin.

```
$ nix-build -A tmux.src --check
checking outputs of '/nix/store/4glcwlmsrgwjr4lnjvaz9xmgmqc5ajgc-source.drv'...

trying https://github.com/tmux/tmux/archive/2.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   114    0   114    0     0    217      0 --:--:-- --:--:-- --:--:--   217
100  622k    0  622k    0     0   364k      0 --:--:--  0:00:01 --:--:-- 1420k
unpacking source archive /build/2.8.tar.gz
/nix/store/ajlv30w3yzqsjsb6rrwrr8v478fgjf30-source
```
