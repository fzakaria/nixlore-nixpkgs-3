From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.50 -> 0.14.51
Date: Tue, 02 Oct 2018 16:44:44 +0000
Message-ID: <47668.c426345972@nixpkgs.nixlore.dev>
In-Reply-To: <47668@nixpkgs.nixlore.dev>
References: <47668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47668#issuecomment-426345972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47668&attempt_id=fe8ae7e2-184c-4b5f-9aaf-03d7bb66a48f)

Attempted: syncthing

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 2444 ms
warning: unable to download 'https://cache.nixos.org/hfnqpkqjq80jyag478wcj1msqwzcgpdy.narinfo': HTTP error 503 (curl error: No error); retrying in 4180 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 4749 ms
warning: unable to download 'https://cache.nixos.org/ypcg6abrslx2sl6mswixnp06jy2jspfp.narinfo': HTTP error 503 (curl error: No error); retrying in 11081 ms
warning: unable to download 'https://cache.nixos.org/hfnqpkqjq80jyag478wcj1msqwzcgpdy.narinfo': HTTP error 503 (curl error: No error); retrying in 9659 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 10969 ms
warning: unable to download 'https://cache.nixos.org/ypcg6abrslx2sl6mswixnp06jy2jspfp.narinfo': HTTP error 503 (curl error: No error); retrying in 16786 ms
warning: unable to download 'https://cache.nixos.org/hfnqpkqjq80jyag478wcj1msqwzcgpdy.narinfo': HTTP error 503 (curl error: No error); retrying in 18963 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 16616 ms
error: unexpected end-of-file
```
