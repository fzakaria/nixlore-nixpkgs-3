From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cquery: 2018-08-08 -> 2018-10-14 (llvm6 -> llvm7)
Date: Tue, 16 Oct 2018 17:53:47 +0000
Message-ID: <48580.c430334479@nixpkgs.nixlore.dev>
In-Reply-To: <48580@nixpkgs.nixlore.dev>
References: <48580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48580#issuecomment-430334479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48580&attempt_id=ee17e9d0-baef-4169-9ec2-755d733af529)

Attempted: cquery

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 330 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 507 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 1395 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 2601 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 5109 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 10772 ms
warning: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900; retrying in 20299 ms
error: unable to download 'https://cache.nixos.org/5z19n1422liswk17shr7cm17l6dixg4n.narinfo': HTTP error 900
```
