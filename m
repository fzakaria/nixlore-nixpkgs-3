From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: change extension .so -> .dylib on Darwin
Date: Tue, 20 Feb 2018 10:41:57 +0000
Message-ID: <35209.c366937539@nixpkgs.nixlore.dev>
In-Reply-To: <35209@nixpkgs.nixlore.dev>
References: <35209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35209#issuecomment-366937539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35209&attempt_id=e283f097-5a32-4759-a12d-dc36090762f6)

Partial log (click to expand)
```
these paths will be fetched (0.52 MiB download, 3.51 MiB unpacked):
  /nix/store/0slll8b22fiygp8v8vx79mzmb5ayndck-mbedtls-1.3.20
  /nix/store/ibdyl6c34d7z26bfl967shls3gsvd6a8-bcunit-3.0.2
  /nix/store/ybw2qyay364697ibq8qgz7sjbzz4in55-bctoolbox-0.6.0
copying path '/nix/store/ibdyl6c34d7z26bfl967shls3gsvd6a8-bcunit-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0slll8b22fiygp8v8vx79mzmb5ayndck-mbedtls-1.3.20' from 'https://cache.nixos.org'...
copying path '/nix/store/ybw2qyay364697ibq8qgz7sjbzz4in55-bctoolbox-0.6.0' from 'https://cache.nixos.org'...
/nix/store/ybw2qyay364697ibq8qgz7sjbzz4in55-bctoolbox-0.6.0
```
