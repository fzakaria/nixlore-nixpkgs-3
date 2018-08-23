From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: fetch src from HTTPS instead of FTP
Date: Thu, 23 Aug 2018 14:57:22 +0000
Message-ID: <45505.c415448928@nixpkgs.nixlore.dev>
In-Reply-To: <45505@nixpkgs.nixlore.dev>
References: <45505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45505#issuecomment-415448928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45505&attempt_id=29b67554-13b9-4310-96b6-4422875828c0)

Attempted: pcre2

Partial log (click to expand)
```
these paths will be fetched (0.07 MiB download, 0.19 MiB unpacked):
  /nix/store/5pjbamrais8x81nxbaiz0hgx9292w3in-pcre2-10.31-bin
copying path '/nix/store/5pjbamrais8x81nxbaiz0hgx9292w3in-pcre2-10.31-bin' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/5pjbamrais8x81nxbaiz0hgx9292w3in-pcre2-10.31-bin
```
