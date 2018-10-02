From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.0 -> 16.1
Date: Tue, 02 Oct 2018 16:36:40 +0000
Message-ID: <47667.c426343175@nixpkgs.nixlore.dev>
In-Reply-To: <47667@nixpkgs.nixlore.dev>
References: <47667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47667#issuecomment-426343175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47667&attempt_id=674a8193-f12f-4712-9cb7-3ce359774e1a)

Attempted: nano-wallet

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/722rzqwknlmbh4n513rncldjcva956xk.narinfo': HTTP error 503 (curl error: No error); retrying in 9985 ms
warning: unable to download 'https://cache.nixos.org/lwqsda6h1hj72ad1zqgfypyi26s0wjlx.narinfo': HTTP error 503 (curl error: No error); retrying in 2419 ms
warning: unable to download 'https://cache.nixos.org/lwqsda6h1hj72ad1zqgfypyi26s0wjlx.narinfo': HTTP error 503 (curl error: No error); retrying in 4435 ms
warning: unable to download 'https://cache.nixos.org/9yq3k6jgsgq570nqwzhk9nl742cgnqcv.narinfo': HTTP error 503 (curl error: No error); retrying in 16968 ms
warning: unable to download 'https://cache.nixos.org/cmax8j42d03lf3n5df8a6xpdxn2bd4an.narinfo': HTTP error 503 (curl error: No error); retrying in 17705 ms
warning: unable to download 'https://cache.nixos.org/lwqsda6h1hj72ad1zqgfypyi26s0wjlx.narinfo': HTTP error 503 (curl error: No error); retrying in 8998 ms
warning: unable to download 'https://cache.nixos.org/722rzqwknlmbh4n513rncldjcva956xk.narinfo': HTTP error 503 (curl error: No error); retrying in 18673 ms
warning: unable to download 'https://cache.nixos.org/lwqsda6h1hj72ad1zqgfypyi26s0wjlx.narinfo': HTTP error 503 (curl error: No error); retrying in 16205 ms
error (ignored): unable to download 'https://cache.nixos.org/cmax8j42d03lf3n5df8a6xpdxn2bd4an.narinfo': HTTP error 503 (curl error: No error)
error: unexpected end-of-file
```
