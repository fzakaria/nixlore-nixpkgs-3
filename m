From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Explicitly account for current limitations of RISC-V kernels
Date: Sun, 25 Mar 2018 22:06:54 +0000
Message-ID: <37803.c376007541@nixpkgs.nixlore.dev>
In-Reply-To: <37803@nixpkgs.nixlore.dev>
References: <37803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37803#issuecomment-376007541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37803&attempt_id=88a7c892-54d0-42b9-931d-9d01896c21da)

Attempted: kexectools, libseccomp

Partial log (click to expand)
```
these paths will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/kxfc1kcacriisw2mhb4yq6ki6p7fsmjm-libseccomp-2.3.3
copying path '/nix/store/kxfc1kcacriisw2mhb4yq6ki6p7fsmjm-libseccomp-2.3.3' from 'https://cache.nixos.org'...
/nix/store/fm1ql96dshkg4hkkzzm2vnnd1d9v3qa0-kexec-tools-2.0.16
/nix/store/kxfc1kcacriisw2mhb4yq6ki6p7fsmjm-libseccomp-2.3.3
```
