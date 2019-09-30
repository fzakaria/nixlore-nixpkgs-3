From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.13.1 -> 1.13.2
Date: Mon, 30 Sep 2019 11:59:48 +0000
Message-ID: <68609.c536529531@nixpkgs.nixlore.dev>
In-Reply-To: <68609@nixpkgs.nixlore.dev>
References: <68609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68609#issuecomment-536529531
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a problem with the download URL:
```
builder for '/nix/store/wisssp3cl9gr51awq2ppdcjq1g229flb-source.drv' failed with exit code 1; last 7 log lines:
  
  trying https://bitbucket.org/maproom/qmapshack/downloads/qmapshack-1.13.2.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download source from any mirror
cannot build derivation '/nix/store/p78qvr9cdc42pf9f7r7yajf5mgyjshjq-qmapshack-1.13.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wp6wspfm4j17shhpanrybd6ysxh2af5g-env.drv': 1 dependencies couldn't be built
```
