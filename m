From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:37:57 +0000
Message-ID: <32712.r88478288@nixpkgs.nixlore.dev>
In-Reply-To: <32712@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#pullrequestreview-88478288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
fetching path ‘/nix/store/fr0mp90ax2nw17wrx5bx27kpw3py3s8a-go-1.9.2’...

*** Downloading ‘https://cache.nixos.community/nar/06na4a9nd3hg7x2w7xsgih0fzvkyh3fxghq2avy640kzpnk6jz7g.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fr0mp90ax2nw17wrx5bx27kpw3py3s8a-go-1.9.2’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   117  100   117    0     0    117      0  0:00:01 --:--:--  0:00:01  3250

 19 44.9M   19 9151k    0     0  9151k      0  0:00:05  0:00:01  0:00:04 9151k
 42 44.9M   42 19.0M    0     0  9775k      0  0:00:04  0:00:02  0:00:02  9.9M
 62 44.9M   62 27.9M    0     0  9546k      0  0:00:04  0:00:03  0:00:01 9768k
 81 44.9M   81 36.8M    0     0  9431k      0  0:00:04  0:00:04 --:--:-- 9525k
100 44.9M  100 44.9M    0     0  11.2M      0  0:00:04  0:00:04 --:--:-- 9407k

cannot build derivation ‘/nix/store/xmkz213nrw61b65j759v6v6phq94650k-notary-0.4.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xmkz213nrw61b65j759v6v6phq94650k-notary-0.4.3.drv’ failed
```
