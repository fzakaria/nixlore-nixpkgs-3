From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Fri, 27 Jul 2018 20:10:41 +0000
Message-ID: <41908.c408526504@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-408526504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=4e500104-2c27-41e8-87ef-1e2ff6358c0c)

Attempted: skopeo

Partial log (click to expand)
```
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
find: '/nix/store/y75gjykhr3v3xkafyi5xbz2pxdb31fp1-skopeo-0.1.30': No such file or directory
/nix/store/21z7pk0j2k0cy7n7l9dilyywnxs802va-skopeo-0.1.30-bin
```
