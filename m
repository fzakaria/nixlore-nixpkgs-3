From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 17:33:34 +0000
Message-ID: <44408.c410323910@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410323910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=cc03c406-7e03-4293-b1a8-9867fc351e83)

Attempted: actdiag, blockdiag, nwdiag, seqdiag

Partial log (click to expand)
```
these paths will be fetched (4.07 MiB download, 16.32 MiB unpacked):
  /nix/store/chgd7300az2l5n72bvk46qgckzkba3j1-python3.6-nwdiag-1.0.4
  /nix/store/rvcc1k6r5qbw8qfp3wyrg6rrsgd4psn1-python3.6-seqdiag-0.9.6
copying path '/nix/store/chgd7300az2l5n72bvk46qgckzkba3j1-python3.6-nwdiag-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/rvcc1k6r5qbw8qfp3wyrg6rrsgd4psn1-python3.6-seqdiag-0.9.6' from 'https://cache.nixos.org'...
/nix/store/9kpb63gg79lg0shr2v8rsflf220bgkb3-python3.6-actdiag-0.5.4
/nix/store/xyjfw6sjyrgb8d347f0vrdqgddp15vxd-python3.6-blockdiag-1.5.3
/nix/store/chgd7300az2l5n72bvk46qgckzkba3j1-python3.6-nwdiag-1.0.4
/nix/store/rvcc1k6r5qbw8qfp3wyrg6rrsgd4psn1-python3.6-seqdiag-0.9.6
```
