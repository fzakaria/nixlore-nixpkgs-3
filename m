From: "Keats" <Keats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: "error: the group `nixbld' specified in `build-users-group' does not exist"
Date: Sat, 16 Apr 2016 14:16:23 +0000
Message-ID: <5494.c210823616@nixpkgs.nixlore.dev>
In-Reply-To: <5494@nixpkgs.nixlore.dev>
References: <5494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5494#issuecomment-210823616
X-GitHub-Login: Keats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens right now on archlinux as well:

``` bash
performing a single-user installation of Nix...
copying Nix to /nix/store...........................
initialising Nix database...
installing ‘nix-1.11.2’
building path(s) ‘/nix/store/chgli9j96788vf31m98clj5a0n8rgsyy-user-environment’
error: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
nix-binary-tarball-unpack/nix-1.11.2-x86_64-linux/install: unable to install Nix into your default profile
```

EDIT: I had leftover files from a previous installation apparently, removing all of them fixed the install for me
