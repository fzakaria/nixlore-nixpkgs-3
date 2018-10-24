From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.prawcore: 0.15.0 -> 1.0.0
Date: Wed, 24 Oct 2018 07:42:24 +0000
Message-ID: <48967.c432548049@nixpkgs.nixlore.dev>
In-Reply-To: <48967@nixpkgs.nixlore.dev>
References: <48967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48967#issuecomment-432548049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48967&attempt_id=d83919b6-2110-4bfe-9520-81c49c9e3fb9)

Attempted: python36Packages.prawcore

Partial log (click to expand)
```
test_request__with_insufficent_scope (tests.test_sessions.SessionTest) ... ok
test_request__with_invalid_access_token (tests.test_sessions.SessionTest) ... ok
test_request__with_invalid_access_token__retry (tests.test_sessions.SessionTest) ... ok
test_request__with_invalid_authorizer (tests.test_sessions.SessionTest) ... ok

----------------------------------------------------------------------
Ran 90 tests in 0.449s

OK
/nix/store/9rcn9493x91zm81xzdqq5y5382ac689c-python3.6-prawcore-1.0.0
```
