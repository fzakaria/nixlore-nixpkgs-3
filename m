From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Tue, 04 Sep 2018 03:44:33 +0000
Message-ID: <45727.c418232684@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-418232684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45727&attempt_id=da0b51df-b004-4336-97b2-a0e7fc70d2aa)

Attempted: nix, systemd

The following builds were skipped because they don't evaluate on aarch64-linux: ghc

Partial log (click to expand)
```
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (1.64 MiB download, 8.40 MiB unpacked):
  /nix/store/dpknpcrll5qn6zi01j59zynxkxk7l4i4-nix-2.1
  /nix/store/g16yxlv0f1vk3drvrizhf5iwd4jc29v2-nix-2.1-man
copying path '/nix/store/g16yxlv0f1vk3drvrizhf5iwd4jc29v2-nix-2.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/dpknpcrll5qn6zi01j59zynxkxk7l4i4-nix-2.1' from 'https://cache.nixos.org'...
/nix/store/dpknpcrll5qn6zi01j59zynxkxk7l4i4-nix-2.1
/nix/store/pq9rcppjfdkrk4jbx6yrrcl30c7dfhfa-systemd-239
```
