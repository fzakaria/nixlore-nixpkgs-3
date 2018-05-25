From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.supervisor: 3.1.4 -> 3.3.4
Date: Fri, 25 May 2018 21:36:53 +0000
Message-ID: <41085.c392193896@nixpkgs.nixlore.dev>
In-Reply-To: <41085@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085#issuecomment-392193896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41085&attempt_id=ea9ddf7a-8103-4dcd-b38d-4615a40dc4e2)

Attempted: python2Packages.supervisor

Partial log (click to expand)
```
test_tcp_socket_already_taken (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_tcp_w_hostname (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_tcp_w_ip (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_unix (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok
test_unix_bad_sock (supervisor.tests.test_socket_manager.SocketManagerTest) ... ok

----------------------------------------------------------------------
Ran 1118 tests in 2.176s

OK
```
