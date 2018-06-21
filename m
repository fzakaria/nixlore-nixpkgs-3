From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 20:04:28 +0000
Message-ID: <42324.c399225712@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399225712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=13ce65e5-9ba5-4cfc-ae2b-963cbce736c0)

Attempted: libselinux, libsepol, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 264 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 540 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 1226 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 2171 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 5124 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 9258 ms
warning: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error); retrying in 17586 ms
error: unable to download 'https://cache.nixos.org/q7nm5k4zphhalyv63dsqzkk09ci0s1ma.narinfo': HTTP error 503 (curl error: No error)
```
