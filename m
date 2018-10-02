From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 19:38:36 +0000
Message-ID: <47678.c426403351@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-426403351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=49754198-6284-45ee-ad60-2ce38f160b30)

Attempted: coreutils, krb5, patch

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.hfs, darwin.xnu

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.95 MiB download, 3.24 MiB unpacked):
  /nix/store/y2baad5sx4s250b6i94smivgiak7k5p2-krb5-1.15.2
copying path '/nix/store/y2baad5sx4s250b6i94smivgiak7k5p2-krb5-1.15.2' from 'https://cache.nixos.org'...
/nix/store/hr4y6cdbg56hc8b6vjdim5p7247gkk8z-coreutils-8.30
/nix/store/y2baad5sx4s250b6i94smivgiak7k5p2-krb5-1.15.2
/nix/store/8yhhh8h46yz20g6kqsxymzav48942115-patch-2.7.6
```
