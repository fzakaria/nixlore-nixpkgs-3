From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt511.qtbase: fix darwin build
Date: Tue, 10 Jul 2018 15:47:18 +0000
Message-ID: <43290.c403871497@nixpkgs.nixlore.dev>
In-Reply-To: <43290@nixpkgs.nixlore.dev>
References: <43290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43290#issuecomment-403871497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43290&attempt_id=a4cebcc9-174c-48c8-b446-987bdd0b07ee)

Attempted: qt511.qtbase

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 8063k    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 8063k  100 8063k    0     0  8063k      0  0:00:01 --:--:--  0:00:01 8736k

fetching path ‘/nix/store/r3a0cky3iv24i6x3w9if3l3zgkd0k8cz-qtbase-5.11.1-bin’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/0q7qzjqzzybvryzl649rmvjv9klmw0ndscyz22ndz1670br6dn3m.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/r3a0cky3iv24i6x3w9if3l3zgkd0k8cz-qtbase-5.11.1-bin’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  578k  100  578k    0     0   578k      0  0:00:01 --:--:--  0:00:01 3343k

/nix/store/r3a0cky3iv24i6x3w9if3l3zgkd0k8cz-qtbase-5.11.1-bin
```
