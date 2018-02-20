From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: change extension .so -> .dylib on Darwin
Date: Tue, 20 Feb 2018 10:42:09 +0000
Message-ID: <35209.c366937586@nixpkgs.nixlore.dev>
In-Reply-To: <35209@nixpkgs.nixlore.dev>
References: <35209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35209#issuecomment-366937586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35209&attempt_id=4b137929-41b2-4c3c-8fb8-3b5882c27646)

Partial log (click to expand)
```
these paths will be fetched (0.56 MiB download, 3.63 MiB unpacked):
  /nix/store/abhgcr9x4xvfz9nx44jagnk6nsjizmdm-bcunit-3.0.2
  /nix/store/c9pdxi7shqr93ll0v2jfxcgpsqypw6wk-bctoolbox-0.6.0
  /nix/store/riwx86z9pnn00zj9qyz1xihqc95zywad-mbedtls-1.3.20
copying path '/nix/store/abhgcr9x4xvfz9nx44jagnk6nsjizmdm-bcunit-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/riwx86z9pnn00zj9qyz1xihqc95zywad-mbedtls-1.3.20' from 'https://cache.nixos.org'...
copying path '/nix/store/c9pdxi7shqr93ll0v2jfxcgpsqypw6wk-bctoolbox-0.6.0' from 'https://cache.nixos.org'...
/nix/store/c9pdxi7shqr93ll0v2jfxcgpsqypw6wk-bctoolbox-0.6.0
```
