From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix config for echo/test on newer busybox
Date: Sun, 04 Feb 2018 22:12:34 +0000
Message-ID: <34597.c362944489@nixpkgs.nixlore.dev>
In-Reply-To: <34597@nixpkgs.nixlore.dev>
References: <34597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34597#issuecomment-362944489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34597&attempt_id=7c2426de-c4c1-4c6a-a606-c00d5a14da18)

Partial log (click to expand)
```

100  547k  100  547k    0     0   547k      0  0:00:01 --:--:--  0:00:01 1513k

fetching path ‘/nix/store/7i72xnpnk9w2saqcj3s0wma3wvgfgv3y-nix-1.11.16’...

*** Downloading ‘https://cache.nixos.org/nar/0qwdbj6zd0b7rl6flk3958isj7aicj436avfjnajf4ymayr9lqck.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7i72xnpnk9w2saqcj3s0wma3wvgfgv3y-nix-1.11.16’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 61  725k   61  447k    0     0   447k      0  0:00:01 --:--:--  0:00:01 1281k
100  725k  100  725k    0     0   725k      0  0:00:01 --:--:--  0:00:01 1960k

/nix/store/7i72xnpnk9w2saqcj3s0wma3wvgfgv3y-nix-1.11.16
```
