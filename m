From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: fix darwin hash
Date: Fri, 07 Sep 2018 20:15:12 +0000
Message-ID: <46338.c419553594@nixpkgs.nixlore.dev>
In-Reply-To: <46338@nixpkgs.nixlore.dev>
References: <46338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46338#issuecomment-419553594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46338&attempt_id=b8b87bdb-d2a2-421d-b191-a47a3fdbfde8)

Attempted: kubernetes-helm

Partial log (click to expand)
```
100 8991k  100 8991k    0     0  40.8M      0 --:--:-- --:--:-- --:--:-- 40.8M
copying path '/nix/store/mr5kxi7w6vk9yhkhrdx08g52rm0r5gbm-kubectl-1.10.5' from 'https://cache.nixos.org'...
building '/nix/store/7sskz039zy2aghkm2bcjqwcgf6gy4y09-helm-2.10.0.drv'...
building
installing
linux-amd64/
linux-amd64/LICENSE
linux-amd64/helm
linux-amd64/README.md
/nix/store/iz6lgd08ycc0iggn2zsjl7v19pvvbhb6-helm-2.10.0
```
