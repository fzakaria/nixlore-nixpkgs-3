From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: 4.2.3 -> 4.2.5
Date: Mon, 23 Jul 2018 20:19:33 +0000
Message-ID: <44027.c407187608@nixpkgs.nixlore.dev>
In-Reply-To: <44027@nixpkgs.nixlore.dev>
References: <44027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44027#issuecomment-407187608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44027&attempt_id=a4d08a73-10b2-4be3-ab13-080f5fdeb3b8)

Attempted: zeromq

Partial log (click to expand)
```
-- Installing: /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/share/zmq/NEWS.txt
-- Installing: /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/share/cmake/ZeroMQ/ZeroMQTargets.cmake
-- Installing: /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/share/cmake/ZeroMQ/ZeroMQTargets-release.cmake
-- Installing: /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/share/cmake/ZeroMQ/ZeroMQConfig.cmake
-- Installing: /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/share/cmake/ZeroMQ/ZeroMQConfigVersion.cmake
post-installation fixup
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/lib  /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5/bin
patching script interpreter paths in /nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5
/nix/store/cglmsj2aj5zqdkl5ql9f35fp0bcfn8c7-zeromq-4.2.5
```
