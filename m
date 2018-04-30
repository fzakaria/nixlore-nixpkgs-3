From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: support restarts
Date: Mon, 30 Apr 2018 14:51:53 +0000
Message-ID: <39717.c385422533@nixpkgs.nixlore.dev>
In-Reply-To: <39717@nixpkgs.nixlore.dev>
References: <39717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39717#issuecomment-385422533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39717&attempt_id=8a4369c2-6d16-4e46-b50a-78cf705cb9b4)

Attempted: nixos-container

Partial log (click to expand)
```
  /nix/store/hqkys198vq04dgsvbbshqk0lqs64i3w5-perl-File-Slurp-9999.19
  /nix/store/llq51xcbgkq4x27liim07dsrpcy5qqb8-util-linux-2.31.1-bin
  /nix/store/mn2zn6xwkr3zfvbdnqvh9h90cs5p3nc5-shadow-4.5
copying path '/nix/store/hqkys198vq04dgsvbbshqk0lqs64i3w5-perl-File-Slurp-9999.19' from 'https://cache.nixos.org'...
copying path '/nix/store/mn2zn6xwkr3zfvbdnqvh9h90cs5p3nc5-shadow-4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/5p1gk02h3hw9kbmzhg489x8r2l42xqal-util-linux-2.31.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g2kfnim2xpi3zxzmwqi2brlyiharb78a-shadow-4.5-su' from 'https://cache.nixos.org'...
copying path '/nix/store/llq51xcbgkq4x27liim07dsrpcy5qqb8-util-linux-2.31.1-bin' from 'https://cache.nixos.org'...
building '/nix/store/0gcjkb5s15q94xjml287dsp7v99x5zq4-nixos-container.drv'...
/nix/store/i41fi93jycjh5aypbydn48damrl88q6n-nixos-container
```
