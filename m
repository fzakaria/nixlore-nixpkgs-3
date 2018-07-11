From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: Dont copy sources to $out
Date: Wed, 11 Jul 2018 13:11:44 +0000
Message-ID: <43328.c404163523@nixpkgs.nixlore.dev>
In-Reply-To: <43328@nixpkgs.nixlore.dev>
References: <43328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404163523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43328&attempt_id=1bf226d5-a478-415b-bf21-ee8a6690f2a1)

Attempted: go-ethereum

Partial log (click to expand)
```
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
find: '/nix/store/1k89f7k4g8grk2qrlyfh756c3485hqxf-go-ethereum-1.8.11': No such file or directory
/nix/store/jyl5f3j8q7cckq4d1xnf4jdg9196dyk3-go-ethereum-1.8.11-bin
```
