From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Tue, 02 Oct 2018 16:46:03 +0000
Message-ID: <47448.c426346365@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#issuecomment-426346365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47448&attempt_id=c8d37d31-230c-4c00-9ded-f0d415cb63f7)

Attempted: bazel-watcher

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/dcagcm4bpzh3np0kaginayq7jdnbvli4.narinfo': HTTP error 503 (curl error: No error); retrying in 4622 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 5139 ms
warning: unable to download 'https://cache.nixos.org/s0q9fdiyrv47invk6qkmiry2nf2pxn0b.narinfo': HTTP error 503 (curl error: No error); retrying in 18619 ms
warning: unable to download 'https://cache.nixos.org/dcagcm4bpzh3np0kaginayq7jdnbvli4.narinfo': HTTP error 503 (curl error: No error); retrying in 8548 ms
warning: unable to download 'https://cache.nixos.org/hfnqpkqjq80jyag478wcj1msqwzcgpdy.narinfo': HTTP error 503 (curl error: No error); retrying in 9070 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 9215 ms
warning: unable to download 'https://cache.nixos.org/dcagcm4bpzh3np0kaginayq7jdnbvli4.narinfo': HTTP error 503 (curl error: No error); retrying in 17305 ms
warning: unable to download 'https://cache.nixos.org/hfnqpkqjq80jyag478wcj1msqwzcgpdy.narinfo': HTTP error 503 (curl error: No error); retrying in 19531 ms
warning: unable to download 'https://cache.nixos.org/ypskrykzislxa3a4sx7pav1gkdv2jzhl.narinfo': HTTP error 503 (curl error: No error); retrying in 17982 ms
error: unexpected end-of-file
```
