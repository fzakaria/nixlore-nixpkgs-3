From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broken darwin packages (c)
Date: Thu, 13 Sep 2018 21:22:36 +0000
Message-ID: <46628.c421157615@nixpkgs.nixlore.dev>
In-Reply-To: <46628@nixpkgs.nixlore.dev>
References: <46628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46628#issuecomment-421157615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46628&attempt_id=15902280-1846-45ac-9005-7696bab9f70d)

Attempted: cargo-web, cernlib, csfml

Partial log (click to expand)
```
these paths will be fetched (13.77 MiB download, 81.14 MiB unpacked):
  /nix/store/255ckp4x7gi0bbf3p60v62f87gfm841m-csfml-2.4
  /nix/store/n67d7g3936r5f7ljd2v5wz3aa0zwliv4-cernlib-2006
  /nix/store/nzjw1znrrgag6dj9q9hwif6c30i5i0cs-cargo-web-0.6.15
copying path '/nix/store/nzjw1znrrgag6dj9q9hwif6c30i5i0cs-cargo-web-0.6.15' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/n67d7g3936r5f7ljd2v5wz3aa0zwliv4-cernlib-2006' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/255ckp4x7gi0bbf3p60v62f87gfm841m-csfml-2.4' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/nzjw1znrrgag6dj9q9hwif6c30i5i0cs-cargo-web-0.6.15
/nix/store/n67d7g3936r5f7ljd2v5wz3aa0zwliv4-cernlib-2006
/nix/store/255ckp4x7gi0bbf3p60v62f87gfm841m-csfml-2.4
```
