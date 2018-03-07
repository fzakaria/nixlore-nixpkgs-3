From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use unstable melpa for dependencies
Date: Wed, 07 Mar 2018 15:33:37 +0000
Message-ID: <36423.c371177064@nixpkgs.nixlore.dev>
In-Reply-To: <36423@nixpkgs.nixlore.dev>
References: <36423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36423#issuecomment-371177064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36423&attempt_id=ab151d54-b207-4084-b05d-74fd4e11cedf)

Partial log (click to expand)
```
these paths will be fetched (40.36 MiB download, 120.59 MiB unpacked):
  /nix/store/2g2j2yawbxrs9wkvqfgdk0z6pmzv6awi-emacs-25.3
  /nix/store/dzk7zlqcyh49ck1zax3qi92i0b297fz0-libungif-4.1.4
  /nix/store/gcgr3bd2i77k6vjvc2hgrm7xkpw0417c-libselinux-2.4
copying path '/nix/store/gcgr3bd2i77k6vjvc2hgrm7xkpw0417c-libselinux-2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/dzk7zlqcyh49ck1zax3qi92i0b297fz0-libungif-4.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/2g2j2yawbxrs9wkvqfgdk0z6pmzv6awi-emacs-25.3' from 'https://cache.nixos.org'...
/nix/store/2g2j2yawbxrs9wkvqfgdk0z6pmzv6awi-emacs-25.3
```
