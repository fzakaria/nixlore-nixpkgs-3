From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: grpcio: 1.23.0 -> 1.24.2
Date: Sat, 19 Oct 2019 09:27:22 +0000
Message-ID: <71371.c544119695@nixpkgs.nixlore.dev>
In-Reply-To: <71371@nixpkgs.nixlore.dev>
References: <71371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71371#issuecomment-544119695
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind also updating [`grpc`](https://github.com/marsam/nixpkgs/blob/2dca619a073cd7e5e35454979d37b93131ded499/pkgs/development/libraries/grpc/default.nix#L4), and [`pythonPackages.grpcio-tools`](https://github.com/marsam/nixpkgs/blob/2dca619a073cd7e5e35454979d37b93131ded499/pkgs/development/python-modules/grpcio-tools/default.nix#L5)? those packages need to be in-sync.
Also, can you change the commit message to `pythonPackages.grpcio: 1.23.0 -> 1.24.2`
