From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.grpc fails to build
Date: Tue, 13 Sep 2022 21:48:26 +0000
Message-ID: <76876.c1245986520@nixpkgs.nixlore.dev>
In-Reply-To: <76876@nixpkgs.nixlore.dev>
References: <76876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76876#issuecomment-1245986520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't determine when this was fixed, but it builds on master now
```
[14:47:45] jon@nixos ~/projects/nixpkgs (master)
$ nix-build -A pkgsStatic.grpc
/nix/store/vv291ajzzv6smgk8bzcvc07m2p8kj7r0-grpc-static-x86_64-unknown-linux-musl-1.48.1
```
