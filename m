From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: Fix configuration file
Date: Thu, 02 Apr 2020 11:44:41 +0000
Message-ID: <80878.c607795112@nixpkgs.nixlore.dev>
In-Reply-To: <80878@nixpkgs.nixlore.dev>
References: <80878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80878#issuecomment-607795112
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MilesBreslin this package doesn't appear broken to me on `master`:
```
~/nixpkgs> git rev-parse HEAD                                                                                                                                                                       
63f8e22dd8ef523b656bcddb9ad3a115c952f79c
~/nixpkgs> nix-build -A nnn                                                                                                                                                                         
these paths will be fetched (0.05 MiB download, 0.11 MiB unpacked):
  /nix/store/6p1apzacn2q1654r2mj8i6h1zd5vhvjz-nnn-3.0
copying path '/nix/store/6p1apzacn2q1654r2mj8i6h1zd5vhvjz-nnn-3.0' from 'https://cache.nixos.org'...
/nix/store/6p1apzacn2q1654r2mj8i6h1zd5vhvjz-nnn-3.0
```
