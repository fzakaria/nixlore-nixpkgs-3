From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.supervisor: 3.1.4 -> 3.3.4
Date: Fri, 25 May 2018 21:37:09 +0000
Message-ID: <41085.c392193956@nixpkgs.nixlore.dev>
In-Reply-To: <41085@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085#issuecomment-392193956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41085&attempt_id=005edbdd-7a03-4647-b2b6-ce20cf33bd18)

Attempted: python2Packages.supervisor

Partial log (click to expand)
```
test_tcp_socket_already_taken (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_tcp_w_hostname (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_tcp_w_ip (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_unix (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_unix_bad_sock (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok

----------------------------------------------------------------------
Ran 1118 tests in 4.006s

OK
```
