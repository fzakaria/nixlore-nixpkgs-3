From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libtiff: fix download url
Date: Wed, 28 Nov 2018 23:49:20 +0000
Message-ID: <51193.c442650741@nixpkgs.nixlore.dev>
In-Reply-To: <51193@nixpkgs.nixlore.dev>
References: <51193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51193#issuecomment-442650741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51193&attempt_id=40ac4668-6067-4304-b181-5e59332fcfe7)

Attempted: libtiff

Partial log (click to expand)
```
these paths will be fetched (0.38 MiB download, 1.22 MiB unpacked):
  /nix/store/0pw5xflvkchcgbscli9qhyf025ijr38p-libtiff-4.0.9-bin
  /nix/store/p0hfz1v6kbfm3si7kz4myyln7aikwwyy-libtiff-4.0.9
  /nix/store/zwlzkh9kp3fs9aa8mgljv574rs5gbby3-libjpeg-8d
copying path '/nix/store/zwlzkh9kp3fs9aa8mgljv574rs5gbby3-libjpeg-8d' from 'https://cache.nixos.org'...
copying path '/nix/store/p0hfz1v6kbfm3si7kz4myyln7aikwwyy-libtiff-4.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/0pw5xflvkchcgbscli9qhyf025ijr38p-libtiff-4.0.9-bin' from 'https://cache.nixos.org'...
/nix/store/0pw5xflvkchcgbscli9qhyf025ijr38p-libtiff-4.0.9-bin
```
