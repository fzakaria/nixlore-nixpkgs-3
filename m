From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: support restarts
Date: Mon, 30 Apr 2018 14:51:41 +0000
Message-ID: <39717.c385422470@nixpkgs.nixlore.dev>
In-Reply-To: <39717@nixpkgs.nixlore.dev>
References: <39717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39717#issuecomment-385422470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39717&attempt_id=217d3c43-8542-40aa-a06f-cd8e70a3e956)

Attempted: nixos-container

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/ycx9bqysf99vnmn9324almwc7jzxir16-nixos-container.drv
these paths will be fetched (0.02 MiB download, 0.08 MiB unpacked):
  /nix/store/33my3qwn5zjga3fqm39saf54g2sq1qz3-perl-File-Slurp-9999.19
  /nix/store/8i9gsrj67dj1w108lm77qxiy7pcks3n2-shadow-4.5-su
copying path '/nix/store/33my3qwn5zjga3fqm39saf54g2sq1qz3-perl-File-Slurp-9999.19' from 'https://cache.nixos.org'...
copying path '/nix/store/8i9gsrj67dj1w108lm77qxiy7pcks3n2-shadow-4.5-su' from 'https://cache.nixos.org'...
building '/nix/store/ycx9bqysf99vnmn9324almwc7jzxir16-nixos-container.drv'...
/nix/store/902ilix3n26vdw7740kg66q07vn9pl8c-nixos-container
```
