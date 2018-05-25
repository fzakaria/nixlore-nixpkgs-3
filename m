From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.supervisor: 3.1.4 -> 3.3.4
Date: Fri, 25 May 2018 21:36:52 +0000
Message-ID: <41085.c392193891@nixpkgs.nixlore.dev>
In-Reply-To: <41085@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085#issuecomment-392193891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41085&attempt_id=a9487932-355a-471f-bbc2-4da1312a171f)

Attempted: python2Packages.supervisor

Partial log (click to expand)
```
test_continue_request_no_params_in_request (supervisor.tests.test_xmlrpc.XMLRPCHandlerTests) ... ok
test_continue_request_nosuchmethod (supervisor.tests.test_xmlrpc.XMLRPCHandlerTests) ... ok
test_ctor (supervisor.tests.test_xmlrpc.XMLRPCHandlerTests) ... ok
test_match (supervisor.tests.test_xmlrpc.XMLRPCHandlerTests) ... ok
test_xmlrpc_marshal (supervisor.tests.test_xmlrpc.XMLRPCMarshallingTests) ... ok

----------------------------------------------------------------------
Ran 1130 tests in 2.527s

OK
```
