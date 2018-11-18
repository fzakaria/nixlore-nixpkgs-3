From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdma-core: 20.1 -> 21
Date: Sun, 18 Nov 2018 16:00:49 +0000
Message-ID: <50576.c439703476@nixpkgs.nixlore.dev>
In-Reply-To: <50576@nixpkgs.nixlore.dev>
References: <50576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50576#issuecomment-439703476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50576&attempt_id=130ffa19-e244-4728-af44-b1de959c926e)

Attempted: openmpi

The following builds were skipped because they don't evaluate on x86_64-darwin: infiniband-diags, opensm

Partial log (click to expand)
```
  /nix/store/jby2rfdvj6bw5rm9kfyf6df2bw5g04cv-gfortran-7.3.0
  /nix/store/l36snhjpjzjlxq96r3dcy4l82c7nfsi9-gfortran-wrapper-7.3.0
  /nix/store/nvp4v9kr2vhvj2jy4lspyzir3chqx82s-libmpc-1.1.0
  /nix/store/s8d0nk1zan45g5vr1c5wj0qjf737spxa-expand-response-params
copying path '/nix/store/s8d0nk1zan45g5vr1c5wj0qjf737spxa-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/nvp4v9kr2vhvj2jy4lspyzir3chqx82s-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jby2rfdvj6bw5rm9kfyf6df2bw5g04cv-gfortran-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l36snhjpjzjlxq96r3dcy4l82c7nfsi9-gfortran-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3' from 'https://cache.nixos.org'...
/nix/store/clmxj8w3kq9qggl16hhggdfqk4xi91da-openmpi-3.1.3
```
