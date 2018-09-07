From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: 0.8.1 -> 0.9.0
Date: Fri, 07 Sep 2018 06:37:29 +0000
Message-ID: <46191.c419338381@nixpkgs.nixlore.dev>
In-Reply-To: <46191@nixpkgs.nixlore.dev>
References: <46191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46191#issuecomment-419338381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46191&attempt_id=24d79a87-1289-4bb1-be2c-59d1c525fa43)

Attempted: python36Packages.locustio, python27Packages.locustio

Partial log (click to expand)
```
test_slow_redirect (locust.test.test_client.TestHttpSession) ... ok
test_streaming_response (locust.test.test_client.TestHttpSession) ... ok
test_wrong_url (locust.test.test_client.TestHttpSession) ... ok

----------------------------------------------------------------------
Ran 103 tests in 9.706s

OK
/nix/store/g5x77hshbdbksqgwnvlqkgf9lv684ysl-python3.6-locustio-0.9.0
/nix/store/lww6q45icnxk218vf739vkfbd3xnk7ay-python2.7-locustio-0.9.0
```
