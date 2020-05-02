From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Sat, 02 May 2020 10:24:57 +0000
Message-ID: <86242.c622931646@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-622931646
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hash mismatch error when trying to build on Debian. Don't know if this is expected because I'm not on NixOS
```
hash mismatch in fixed-output derivation '/nix/store/7z3i88346qxvckvk0hlakzkca5fb4mja-ipfs-0.5.0-go-modules':
  wanted: sha256:00xgsvpl47miy6paxl8yn6p76h6ssccackh50z0l4r5s7wcc25q8
  got:    sha256:10vfhvzk81lcyd4nnvarkvxs8lpfddgnih0ccybsqfn7d19a4jn0
cannot build derivation '/nix/store/fv54r7czipsqy5mvb2azw60wdc1a6gq2-ipfs-0.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fv54r7czipsqy5mvb2azw60wdc1a6gq2-ipfs-0.5.0.drv' failed
```

Edit: Sorry, disregard this. My nixpkgs was out of date. All working now.
