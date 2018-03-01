From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: fix build on darwin
Date: Thu, 01 Mar 2018 17:36:58 +0000
Message-ID: <36179.c369669307@nixpkgs.nixlore.dev>
In-Reply-To: <36179@nixpkgs.nixlore.dev>
References: <36179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36179#issuecomment-369669307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36179&attempt_id=18f6d8f0-f095-40b9-a990-f8e4a3c9ed20)

Partial log (click to expand)
```
these paths will be fetched (0.53 MiB download, 1.63 MiB unpacked):
  /nix/store/xf12si86qk7zblb3yrlpn15ilnd9appa-exa-0.8.0
fetching path ‘/nix/store/xf12si86qk7zblb3yrlpn15ilnd9appa-exa-0.8.0’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/11kmfg8dzcym9j9gr9lriwh2a7587ic5m9jrfpqzrazi2cx6gh16.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/xf12si86qk7zblb3yrlpn15ilnd9appa-exa-0.8.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  547k  100  547k    0     0   547k      0  0:00:01 --:--:--  0:00:01 3698k

/nix/store/xf12si86qk7zblb3yrlpn15ilnd9appa-exa-0.8.0
```
